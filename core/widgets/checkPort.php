<?php
class checkPort
{
    public static function Run($ip, $ports)
    {
        $host = $ip;
        $ports = array($ports);

        foreach ($ports as $port)
        {
            $connection = @fsockopen($host, $port);
            if (is_resource($connection)) {
                return true;
            } else {
                return false;
            }
        }
    }
}
