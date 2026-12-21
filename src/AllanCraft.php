<?php

declare(strict_types=1);

namespace AllanMCarvalho\AllanCraft;

use ArtisanToolbox\Maintainer\Versionable\Contracts\Versionable;
use ArtisanToolbox\Maintainer\Versionable\Contracts\WithReadmeHead;
use ArtisanToolbox\Maintainer\Versionable\Readme\Badge;
use ArtisanToolbox\Maintainer\Versionable\Readme\Head;

final class AllanCraft implements Versionable, WithReadmeHead
{
    public const string VERSION = '1.0.0';

    public function readmeHead(): Head
    {
        return (new Head)
            ->withTitle('AllanCraft')
            ->withDescription('Uma coleção modular de skills, boas práticas e fluxos de trabalho para desenvolvimento web com agentes de IA, compatível com Claude Code e Codex.')
            ->addBadge(Badge::releaseVersion('https://github.com/allanmcarvalho/allancraft/releases'))
            ->addBadge(Badge::make(
                link: 'https://www.php.net/',
                imgSrc: 'https://img.shields.io/badge/PHP-%5E8.5-777BB4?style=flat-square&logo=php&logoColor=white',
                imgAlt: 'PHP',
            ))
            ->addBadge(Badge::make(
                link: 'https://laravel.com/docs/boost',
                imgSrc: 'https://img.shields.io/badge/Laravel%20Boost-2.x-FF2D20?style=flat-square&logo=laravel&logoColor=white',
                imgAlt: 'Laravel Boost',
            ))
            ->addBadge(Badge::make(
                link: 'https://developers.openai.com/codex/skills/',
                imgSrc: 'https://img.shields.io/badge/Codex-compatible-111827?style=flat-square',
                imgAlt: 'Codex',
            ))
            ->addBadge(Badge::make(
                link: 'https://code.claude.com/docs/en/skills',
                imgSrc: 'https://img.shields.io/badge/Claude%20Code-compatible-D97757?style=flat-square',
                imgAlt: 'Claude Code',
            ))
            ->addBadge(Badge::make(
                link: 'https://github.com/allanmcarvalho/allancraft/actions/workflows/validate.yml?query=branch%3A1.x',
                imgSrc: 'https://img.shields.io/github/actions/workflow/status/allanmcarvalho/allancraft/validate.yml?branch=1.x&label=Skills&style=flat-square',
                imgAlt: 'Skills validation',
            ));
    }
}
