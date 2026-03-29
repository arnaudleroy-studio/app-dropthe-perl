use strict;
use warnings;
use Test::More tests => 9;

BEGIN { use_ok('App::DropThe') }

# Test slugify
use App::DropThe qw(slugify entity_url format_tier search_entities);

is(slugify('The Dark Knight Rises'), 'the-dark-knight-rises', 'slugify basic');
is(slugify('Hello, World!'), 'hello-world', 'slugify strips punctuation');
is(slugify(''), '', 'slugify empty string');

# Test entity_url
is(entity_url('movies', 'inception-2010'), 'https://dropthe.org/movies/inception-2010/', 'entity_url movies');
is(entity_url('cryptocurrencies', 'bitcoin'), 'https://dropthe.org/crypto/bitcoin/', 'entity_url crypto');

# Test format_tier
like(format_tier('S'), qr/Legendary/, 'format_tier S');
is(format_tier('X'), '', 'format_tier invalid');

# Test search_entities
my @entities = (
    { name => 'The Matrix', type => 'movies' },
    { name => 'Bitcoin', type => 'cryptocurrencies' },
    { name => 'Matrix Reloaded', type => 'movies' },
);
my $results = search_entities(\@entities, query => 'matrix', type => 'movies');
is(scalar @$results, 2, 'search_entities finds matching entries');
