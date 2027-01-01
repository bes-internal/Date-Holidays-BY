#!perl
use strict;
use warnings;
use File::Path qw(remove_tree);

system('perl', 'dev/exec.pl', 'minil', 'clean', '-y') if -x 'dev/local/bin/minil';
remove_tree('.build') if -d '.build';
remove_tree('dev/local') if -d 'dev/local';

print "done\n";
