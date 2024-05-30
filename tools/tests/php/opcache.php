<?php

if (function_exists('opcache_get_status')) {
    $status = opcache_get_status();
    if ($status && isset($status['opcache_enabled'])) {
        echo $status['opcache_enabled'] ? "OPcache is enabled" : "OPcache is disabled";
    } else {
        echo "OPcache is disabled";
    }
} else {
    echo "OPcache extension is not installed";
}
