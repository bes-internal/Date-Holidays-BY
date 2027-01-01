#!perl
# Runs a command with the dependencies from dev/local (like "carton exec"):
#   perl dev/exec.pl minil test
use strict;
use warnings;
use FindBin;

die "Usage: perl dev/exec.pl command [args]\n" unless @ARGV;

$ENV{PERL5LIB} = join ':', "$FindBin::Bin/local/lib/perl5", grep { defined } $ENV{PERL5LIB};
$ENV{PATH} = "$FindBin::Bin/local/bin:$ENV{PATH}";
if ($ARGV[0] eq 'minil' && !grep { /^--(no-)?auto-install$/ } @ARGV) {
    splice @ARGV, 1, 0, '--no-auto-install';
}
exec @ARGV or die "Can't run $ARGV[0]: $!\n";
