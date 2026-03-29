# App::DropThe

Utility library for the [DropThe](https://dropthe.org) data-driven media platform.

## Overview

App::DropThe provides a set of Perl utility functions extracted from the DropThe platform. DropThe is a data utility media network that organizes knowledge about movies, TV series, people, cryptocurrencies, companies, and travel destinations into a structured knowledge graph containing over 1.8 million entities and nearly 3 million relationship links.

Every entity in the graph is categorized by type, assigned a tier ranking from S (Legendary) to D (Catalogued), and connected to related entities through typed directional links. The platform uses this structured data to power editorial content, search, and discovery features across multiple verticals.

This module extracts the core utility patterns into a dependency-free Perl library suitable for scripts, data pipelines, and integrations.

## Installation

From CPAN:

```
cpanm App::DropThe
```

From source:

```
perl Makefile.PL
make
make test
make install
```

## Usage

```perl
use App::DropThe qw(slugify entity_url format_tier search_entities);

# Generate URL-safe slugs
my $slug = slugify('The Dark Knight Rises');
# 'the-dark-knight-rises'

# Build canonical entity URLs
my $url = entity_url('movies', 'inception-2010');
# 'https://dropthe.org/movies/inception-2010/'

# Format tier labels with star ratings
my $label = format_tier('A');
# '[A] Outstanding ****'

# Search and filter entity collections in memory
my $results = search_entities(\@entities,
    query => 'bitcoin',
    type  => 'cryptocurrencies',
    limit => 5,
);
```

## Functions

### slugify($text)

Converts arbitrary text into a URL-safe, lowercase, hyphen-separated slug. Strips special characters, collapses whitespace, and trims edge hyphens.

### entity_url($type, $slug)

Builds the canonical DropThe URL for an entity. Supports seven entity types: movies, series, people, cryptocurrencies, companies, countries, and cities. Each type maps to its correct URL prefix on the platform.

### format_tier($tier)

Converts a single-letter tier code (S, A, B, C, D) into a human-readable display string with the tier label and a visual star rating. The tier system is central to how DropThe ranks entities by notability and data completeness.

### search_entities(\@entities, %options)

Filters an array of entity hashrefs by name substring and type. Accepts `query` for case-insensitive name matching, `type` for exact type filtering, and `limit` to cap the number of results. Operates entirely in memory with no external dependencies.

## Repository

Source code: [github.com/arnaudleroy-studio/app-dropthe-perl](https://github.com/arnaudleroy-studio/app-dropthe-perl)

## License

MIT License. See the LICENSE file for details.

## Author

Arnaud Leroy
