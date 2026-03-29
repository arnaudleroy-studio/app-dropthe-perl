use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME             => 'App::DropThe',
    VERSION_FROM     => 'lib/App/DropThe.pm',
    ABSTRACT         => 'Utility library for the DropThe data-driven media platform',
    AUTHOR           => 'Arnaud Leroy <arnaud@dropthe.org>',
    LICENSE          => 'mit',
    MIN_PERL_VERSION => '5.010',
    PREREQ_PM        => {},
    TEST_REQUIRES    => {
        'Test::More' => '0.96',
    },
    META_MERGE => {
        'meta-spec' => { version => 2 },
        resources   => {
            homepage   => 'https://dropthe.org',
            repository => {
                type => 'git',
                url  => 'https://github.com/arnaudleroy-studio/app-dropthe-perl.git',
                web  => 'https://github.com/arnaudleroy-studio/app-dropthe-perl',
            },
            bugtracker => {
                web => 'https://github.com/arnaudleroy-studio/app-dropthe-perl/issues',
            },
        },
    },
);
