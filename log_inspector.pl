#!/usr/bin/perl
# ============================================================
# ZERNYX Log Inspector
# Desarrollo realizado por Matías Frutos a través de ZERNYX
#
# Descripción:
# Herramienta simple en Perl para analizar archivos LOG/TXT.
# Detecta errores, advertencias, información, direcciones IP
# y genera un reporte técnico automático.
# ============================================================

use strict;
use warnings;
use File::Basename;
use POSIX qw(strftime);

# ============================================================
# CONFIGURACIÓN GENERAL
# ============================================================

my $LOGS_DIR    = "logs";
my $REPORTS_DIR = "reports";

# ============================================================
# VALIDACIÓN DE ARGUMENTOS
# ============================================================

if (@ARGV < 1) {
    print "\n";
    print "============================================================\n";
    print " ZERNYX Log Inspector\n";
    print "============================================================\n";
    print " Uso:\n";
    print "   perl log_inspector.pl logs/ejemplo.log\n";
    print "\n";
    print " Ejemplo:\n";
    print "   perl log_inspector.pl logs/ejemplo.log\n";
    print "============================================================\n";
    exit;
}

my $archivo_log = $ARGV[0];

if (!-e $archivo_log) {
    die "\nERROR: El archivo no existe: $archivo_log\n";
}

if (!-f $archivo_log) {
    die "\nERROR: La ruta indicada no es un archivo valido.\n";
}

# ============================================================
# CREAR CARPETA DE REPORTES SI NO EXISTE
# ============================================================

if (!-d $REPORTS_DIR) {
    mkdir $REPORTS_DIR or die "No se pudo crear la carpeta $REPORTS_DIR: $!\n";
}

# ============================================================
# VARIABLES DE ANÁLISIS
# ============================================================

my $total_lineas   = 0;
my $total_error    = 0;
my $total_warning  = 0;
my $total_info     = 0;
my $total_ips      = 0;

my @errores_detectados;
my @warnings_detectados;
my @ips_detectadas;
my @lineas_relevantes;

# ============================================================
# APERTURA Y LECTURA DEL ARCHIVO
# ============================================================

open(my $fh, "<", $archivo_log) or die "No se pudo abrir el archivo: $!\n";

while (my $linea = <$fh>) {
    chomp($linea);
    $total_lineas++;

    # Detectar ERROR
    if ($linea =~ /error/i) {
        $total_error++;
        push @errores_detectados, "Linea $total_lineas: $linea";
        push @lineas_relevantes, "ERROR | Linea $total_lineas | $linea";
    }

    # Detectar WARNING / WARN / ADVERTENCIA
    if ($linea =~ /warning|warn|advertencia/i) {
        $total_warning++;
        push @warnings_detectados, "Linea $total_lineas: $linea";
        push @lineas_relevantes, "WARNING | Linea $total_lineas | $linea";
    }

    # Detectar INFO
    if ($linea =~ /info/i) {
        $total_info++;
    }

    # Detectar IPs
    while ($linea =~ /\b(?:\d{1,3}\.){3}\d{1,3}\b/g) {
        my $ip = $&;

        if (es_ip_valida($ip)) {
            $total_ips++;
            push @ips_detectadas, $ip;
        }
    }
}

close($fh);

# ============================================================
# ELIMINAR IPs DUPLICADAS
# ============================================================

my %ips_unicas;
foreach my $ip (@ips_detectadas) {
    $ips_unicas{$ip} = 1;
}

my @ips_finales = sort keys %ips_unicas;

# ============================================================
# CALCULAR ESTADO GENERAL
# ============================================================

my $estado_general = "OK";

if ($total_error > 0) {
    $estado_general = "CRITICO";
} elsif ($total_warning > 0) {
    $estado_general = "REVISAR";
}

# ============================================================
# GENERAR NOMBRE DEL REPORTE
# ============================================================

my $fecha = strftime("%Y%m%d_%H%M%S", localtime);
my $nombre_base = basename($archivo_log);
$nombre_base =~ s/\.[^.]+$//;

my $reporte = "$REPORTS_DIR/reporte_${nombre_base}_$fecha.txt";

# ============================================================
# GENERAR REPORTE
# ============================================================

open(my $out, ">", $reporte) or die "No se pudo crear el reporte: $!\n";

print $out "============================================================\n";
print $out " ZERNYX LOG INSPECTOR - REPORTE TECNICO\n";
print $out "============================================================\n";
print $out " Archivo analizado : $archivo_log\n";
print $out " Fecha de analisis : " . strftime("%d/%m/%Y %H:%M:%S", localtime) . "\n";
print $out " Estado general    : $estado_general\n";
print $out "============================================================\n\n";

print $out "RESUMEN EJECUTIVO\n";
print $out "------------------------------------------------------------\n";
print $out " Total de lineas       : $total_lineas\n";
print $out " Total de errores      : $total_error\n";
print $out " Total de advertencias : $total_warning\n";
print $out " Total de info         : $total_info\n";
print $out " IPs detectadas        : " . scalar(@ips_finales) . "\n\n";

print $out "IPS DETECTADAS\n";
print $out "------------------------------------------------------------\n";

if (@ips_finales) {
    foreach my $ip (@ips_finales) {
        print $out "- $ip\n";
    }
} else {
    print $out "No se detectaron direcciones IP.\n";
}

print $out "\n";

print $out "ERRORES DETECTADOS\n";
print $out "------------------------------------------------------------\n";

if (@errores_detectados) {
    foreach my $error (@errores_detectados) {
        print $out "- $error\n";
    }
} else {
    print $out "No se detectaron errores.\n";
}

print $out "\n";

print $out "ADVERTENCIAS DETECTADAS\n";
print $out "------------------------------------------------------------\n";

if (@warnings_detectados) {
    foreach my $warning (@warnings_detectados) {
        print $out "- $warning\n";
    }
} else {
    print $out "No se detectaron advertencias.\n";
}

print $out "\n";

print $out "LINEAS RELEVANTES\n";
print $out "------------------------------------------------------------\n";

if (@lineas_relevantes) {
    foreach my $item (@lineas_relevantes) {
        print $out "- $item\n";
    }
} else {
    print $out "No se detectaron lineas relevantes.\n";
}

print $out "\n";
print $out "============================================================\n";
print $out " Fin del reporte\n";
print $out "============================================================\n";

close($out);

# ============================================================
# SALIDA EN CONSOLA
# ============================================================

print "\n";
print "============================================================\n";
print " ZERNYX Log Inspector\n";
print "============================================================\n";
print " Archivo analizado : $archivo_log\n";
print " Estado general    : $estado_general\n";
print " Total de lineas   : $total_lineas\n";
print " Errores           : $total_error\n";
print " Advertencias      : $total_warning\n";
print " IPs detectadas    : " . scalar(@ips_finales) . "\n";
print "------------------------------------------------------------\n";
print " Reporte generado:\n";
print " $reporte\n";
print "============================================================\n";
print "\n";

# ============================================================
# FUNCIÓN: VALIDAR IP
# ============================================================

sub es_ip_valida {
    my ($ip) = @_;

    my @partes = split(/\./, $ip);

    return 0 unless @partes == 4;

    foreach my $parte (@partes) {
        return 0 if $parte !~ /^\d+$/;
        return 0 if $parte < 0 || $parte > 255;
    }

    return 1;
}