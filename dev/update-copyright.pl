#!perl
use strict;
use warnings;
use utf8;

my $year = $ARGV[0] || ( (localtime)[5] + 1900 );
die "Invalid year: $year\n" unless $year =~ /^\d{4}$/;

my @targets = (
    [ 'lib/Date/Holidays/BY.pm', qr/(This software is [Cc]opyright \(c\) 2017-)\d{4}( by Vladimir Varlamov\.)/ ],
    [ 'README.md',               qr/(This software is [Cc]opyright \(c\) 2017-)\d{4}( by Vladimir Varlamov\.)/ ],
    [ 'LICENSE',                 qr/(This software is [Cc]opyright \(c\) 2017-)\d{4}( by Vladimir Varlamov\.)/ ],
    [ 'README',                  qr/(Copyright © 2017-)\d{4}( Vladimir Varlamov <bes\.internal\@gmail\.com>)/ ],
);

for my $target (@targets) {
    my ( $file, $re ) = @{$target};
    next unless -f $file;

    open my $in, '<:encoding(UTF-8)', $file or die "Can't read $file: $!\n";
    local $/;
    my $content = <$in>;
    close $in;

    my $updated = $content;
    my $count = ( $updated =~ s/$re/${1}${year}${2}/g );
    die "Copyright pattern not found in $file\n" unless $count;

    next if $updated eq $content;

    open my $out, '>:encoding(UTF-8)', $file or die "Can't write $file: $!\n";
    print {$out} $updated or die "Can't write $file: $!\n";
    close $out or die "Can't close $file: $!\n";
    print "Updated copyright year to 2017-$year in $file\n";
}
