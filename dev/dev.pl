#!perl
use strict;
use warnings;

system('cpm', 'install', '--cpanfile', 'dev/cpanfile', '-L', 'dev/local') == 0
    or die "cpm install dev/cpanfile failed\n";
system('cpm', 'install', '--cpanfile', 'cpanfile', '-L', 'dev/local') == 0
    or die "cpm install cpanfile failed\n";

print "done\n";
