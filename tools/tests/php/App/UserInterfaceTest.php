<?php

namespace Tests\App;

interface UserInterfaceTest
{
    public function getName(): string;

    public function getEmail(): string;

    public function getAge(): int;
}
