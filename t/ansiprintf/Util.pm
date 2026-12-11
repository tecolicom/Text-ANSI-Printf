use v5.14;
use warnings;

use App::ansiprintf;
use Command::Run;

sub ansiprintf {
    my @argv = @_;
    my $result = Command::Run->new(
	command => [ sub { App::ansiprintf->new->run(@argv) } ],
	stderr  => 'capture',
	)->run;
    { stdout => $result->{data}, stderr => $result->{error} };
}

1;
