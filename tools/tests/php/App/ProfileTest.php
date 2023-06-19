<?php

namespace Tests\App;

class ProfileTest
{
    private PlayerTest $player;

    public function __construct(PlayerTest $player)
    {
        $this->player = $player;
    }

    /**
     * @return PlayerTest
     */
    public function getPlayer(): PlayerTest
    {
        return $this->player;
    }

    public function getProfile(): array
    {
        return [
            'player' => $this->player,
            'subscriptions' => [
                'sub_a',
                'sub_b',
                'sub_c',
            ]
        ];
    }
}
