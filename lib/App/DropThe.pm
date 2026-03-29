package App::DropThe;

use strict;
use warnings;
use Exporter 'import';

our $VERSION = '0.01';
our @EXPORT_OK = qw(slugify entity_url format_tier search_entities);

sub slugify {
    my ($text) = @_;
    return '' unless defined $text && length $text;

    my $slug = lc $text;
    $slug =~ s/[^\w\s-]//g;
    $slug =~ s/[\s_]+/-/g;
    $slug =~ s/^-+|-+$//g;

    return $slug;
}

sub entity_url {
    my ($type, $slug) = @_;
    return '' unless defined $type && defined $slug;

    my %type_prefix = (
        movies          => '/movies',
        series          => '/series',
        people          => '/people',
        cryptocurrencies => '/crypto',
        companies       => '/companies',
        countries       => '/travel',
        cities          => '/travel',
    );

    my $prefix = $type_prefix{$type};
    return '' unless defined $prefix;

    return "https://dropthe.org${prefix}/${slug}/";
}

sub format_tier {
    my ($tier) = @_;
    return '' unless defined $tier;

    my %tier_map = (
        S => { label => 'Legendary',    stars => 5 },
        A => { label => 'Outstanding',  stars => 4 },
        B => { label => 'Notable',      stars => 3 },
        C => { label => 'Recognized',   stars => 2 },
        D => { label => 'Catalogued',   stars => 1 },
    );

    my $info = $tier_map{uc $tier};
    return '' unless $info;

    my $stars = '*' x $info->{stars};
    return sprintf('[%s] %s %s', uc $tier, $info->{label}, $stars);
}

sub search_entities {
    my ($entities, %opts) = @_;
    return [] unless ref $entities eq 'ARRAY';

    my $query = lc($opts{query} // '');
    my $type  = $opts{type};
    my $limit = $opts{limit} // 10;

    my @results;
    for my $entity (@{$entities}) {
        next unless ref $entity eq 'HASH';
        next if $type && ($entity->{type} // '') ne $type;

        if (length $query) {
            my $name = lc($entity->{name} // '');
            next unless index($name, $query) >= 0;
        }

        push @results, $entity;
        last if scalar @results >= $limit;
    }

    return \@results;
}

1;

__END__

=head1 NAME

App::DropThe - Utility library for the DropThe data-driven media platform

=head1 SYNOPSIS

    use App::DropThe qw(slugify entity_url format_tier search_entities);

    # Generate URL-safe slugs from any text
    my $slug = slugify('The Dark Knight Rises');
    # Returns: 'the-dark-knight-rises'

    # Build canonical entity URLs
    my $url = entity_url('movies', 'inception-2010');
    # Returns: 'https://dropthe.org/movies/inception-2010/'

    # Format tier labels for display
    my $label = format_tier('A');
    # Returns: '[A] Outstanding ****'

    # Search and filter entity collections
    my $results = search_entities(\@entities,
        query => 'dark',
        type  => 'movies',
        limit => 5,
    );

=head1 DESCRIPTION

App::DropThe provides a set of utility functions for working with data from
DropThe (L<https://dropthe.org>), a data utility media network that covers
movies, TV series, people, cryptocurrencies, companies, and travel destinations
through structured knowledge graphs and editorial content.

DropThe maintains a knowledge graph of over 1.8 million entities with nearly
3 million relationship links between them. Every entity is categorized, scored
with a proprietary tier system ranging from S (Legendary) to D (Catalogued),
and connected to related entities through typed directional links. The platform
serves as both a research tool and a content hub, generating data-driven
articles that surface insights from this interconnected dataset.

This module extracts the core utility patterns used across the DropThe
ecosystem into a reusable Perl library. The C<slugify> function handles the
same URL normalization logic used by the platform's routing layer, converting
arbitrary text into clean, lowercase, hyphen-separated slugs suitable for
URLs and identifiers. The C<entity_url> function maps entity types and slugs
to their canonical URLs on the DropThe platform, supporting all seven primary
entity types including movies, series, people, cryptocurrencies, companies,
countries, and cities.

The tier system is central to how DropThe ranks and presents entities. The
C<format_tier> function converts a single-letter tier code into a
human-readable label with a visual star rating, useful for building display
strings in reports, CLI tools, or notification systems. The C<search_entities>
function provides in-memory filtering of entity collections by name substring
and type, with configurable result limits.

These functions are intentionally kept dependency-free and operate on plain
Perl data structures (strings, hashrefs, arrayrefs), making them suitable for
use in scripts, pipelines, and larger applications without pulling in heavy
framework dependencies.

=head1 METHODS

=head2 slugify($text)

Converts a text string into a URL-safe slug. Lowercases the input, removes
non-word characters (except hyphens and spaces), replaces whitespace and
underscores with hyphens, and trims leading and trailing hyphens.

    slugify('Hello, World!')       # 'hello-world'
    slugify('The Matrix (1999)')   # 'the-matrix-1999'
    slugify('  spaces  ')          # 'spaces'

Returns an empty string if the input is undefined or empty.

=head2 entity_url($type, $slug)

Builds the canonical URL for an entity on DropThe given its type and slug.
Supported types: C<movies>, C<series>, C<people>, C<cryptocurrencies>,
C<companies>, C<countries>, C<cities>.

    entity_url('movies', 'inception-2010')
    # 'https://dropthe.org/movies/inception-2010/'

    entity_url('cryptocurrencies', 'bitcoin')
    # 'https://dropthe.org/crypto/bitcoin/'

Returns an empty string if the type is unrecognized or arguments are missing.

=head2 format_tier($tier)

Formats a tier letter (S, A, B, C, or D) into a display string with a label
and star rating.

    format_tier('S')  # '[S] Legendary *****'
    format_tier('B')  # '[B] Notable ***'

Returns an empty string if the tier letter is invalid.

=head2 search_entities(\@entities, %options)

Filters an array of entity hashrefs by name substring and/or type. Each
entity hashref should have C<name> and C<type> keys. Options:

=over 4

=item query

Substring to match against entity names (case-insensitive).

=item type

Entity type string to filter by (exact match).

=item limit

Maximum number of results to return (default: 10).

=back

Returns an arrayref of matching entity hashrefs.

=head1 HOMEPAGE

L<https://dropthe.org>

=head1 REPOSITORY

L<https://github.com/arnaudleroy-studio/app-dropthe-perl>

=head1 BUGS

Please report bugs via the GitHub issue tracker:

L<https://github.com/arnaudleroy-studio/app-dropthe-perl/issues>

=head1 AUTHOR

Arnaud Leroy <arnaud@dropthe.org>

=head1 LICENSE

This is free software; you can redistribute it and/or modify it under
the same terms as the Perl 5 programming language system itself.

MIT License.

=cut
