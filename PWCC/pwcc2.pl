#!/usr/bin/env perl

=encoding utf8

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
TITLE AND ATTRIBUTION:

Solution in Perl for The Weekly Challenge ###-2,
written by Robbie Hatley on Dow Mon Dm, 2027.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM DESCRIPTION:

Task ###-2: rot13
Submitted by: Robbie Hatley
Write a script which, given a string, prints the rot13
obfuscation of that string.

(See "# INPUTS:" section below for examples.)

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
PROBLEM NOTES:

To solve this problem, I use Perl's "tr" operator.

──────────────────────────────────────────────────────────────────────────────────────────────────────────────
IO NOTES:

Input is via either default data or @ARGV. If using @ARGV, provide one-or-more space-separated arguments.
Each argument must be a single-quoted string. For example:

./ch-2.pl 'pigmentation' 'obfuscation' 'rehabilitation' 'endoplasmic' 'diverticulitis'

Output is to STDOUT and will be each input followed by the corresponding output.

=cut

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# PRAGMAS, MODULES, AND SUBS:

   use v5.40;
   use utf8::all;
   use builtin qw( inf nan );
   no warnings 'experimental::builtin';
   $"=', ';

   # Obfuscate a string:
   sub rot13 ( $s ) {
      $s =~ tr/A-Za-z/N-ZA-Mn-za-m/r;
   }

   # Parse comma-separated lists:
   sub parse_argv_1 ( @bash_args ) {
      my @args = ();
      foreach my $bash_arg (@bash_args) {
         push @args, [map {trim $_} split /,/, $bash_arg, -1];
      }
      return @args;
   }

   # Parse comma-separated lists of whitespace-separated lists:
   sub parse_argv_2 ( @bash_args ) {
      my @args = ();
      foreach my $bash_arg (@bash_args) {
         my @lst_strs = map {trim $_} split ',', $bash_arg;
         push @args, [map {[split /\s+/, $_]} @lst_strs];
      }
      return @args;
   }

   # Parse lists of matrices:
   sub parse_argv_3 ( @bash_args ) {
      my @args = ();
      foreach my $bash_arg (@bash_args) {
         my @mat_strs = map {trim $_} split ';', $bash_arg;
         push @args, [map {[map {[split /\s+/, $_]} map {trim $_} split ',', $_]} @mat_strs];
      }
      return @args;
   }

   # Is a given scalar a ref to an array of 1-or-more ints?
   sub valid ( $aref ) {
      return false unless 'ARRAY' eq reftype $aref;
      return false unless 0 < scalar @$aref;
      foreach my $s (@$aref) {
         return false unless $s =~ m/^0$|^-?[1-9]\d*$/;
      }
      return true;
   }

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# INPUTS:
my @strings = @ARGV ? @ARGV :
(
   'I ate 6oz of steak and 4oz of potato for supper.',
   'My neighbor is a karen who abuses his dog.',
   'Seventeen protesters picketed the corporation.',
);

# ────────────────────────────────────────────────────────────────────────────────────────────────────────────
# MAIN BODY OF PROGRAM:
for my $s (@strings) {
   say '';
   say "Original   string: $s";
   my $o = rot13($s);
   say "Obfuscated string: $o"
}
