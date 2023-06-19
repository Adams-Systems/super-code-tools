<?php

namespace Tests\App;

$player = new PlayerTest();
$player->setName('Player Test');
$player->setEmail('player.test@test.com');
$player->setAge(15);

$profile = new ProfileTest($player);

echo 'Testing code ...';
print_r($profile->getProfile());
