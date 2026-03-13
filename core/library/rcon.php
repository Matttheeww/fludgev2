<?php

class Rcon
{
    private $socket;

    public function __construct()
    {
        $ip = Config::R('emulator_host');
        $port = Config::R('rcon_port');

        $socket = socket_create(AF_INET, SOCK_STREAM, SOL_TCP);

        $result = socket_connect($socket, $ip, $port);
        $this->socket = $socket;
    }

    public function sendCommand($command)
    {
        socket_write($this->socket, $command, strlen($command));
        return socket_read($this->socket, 2048);
    }

    public function hotelAlert($alert, $username)
    {
        $command = ["key" => "hotelalert", "data" => ["message" => $alert, "username" => $username]];
        $command = json_encode($command);
        $this->sendCommand($command);
    }

    public function disconnectUser($id)
    {
        $command = ["key" => "disconnect", "data" => ["user_id" => $id]];
        $command = json_encode($command);
        $this->sendCommand($command);
    }

    public function muteUser($seconds, $id)
    {
        $command = ["key" => "muteuser", "data" => ["duration" => $seconds, "user_id" => $id]];
        $command = json_encode($command);
        $this->sendCommand($command);
    }

    public function stalkUser($id)
    {

        $command = ["key" => "stalkuser", "data" => ["follow_id" => $id, "user_id" => auth()->user()->id]];
        $command = json_encode($command);
        $this->sendCommand($command);
    }

    public function setRank($rank, $id)
    {
        $command = ["key" => "setrank", "data" => ["rank" => $rank, "user_id" => $id]];
        $command = json_encode($command);
        $this->sendCommand($command);
    }

    public function giveCredits($amount, $user_id)
    {
        $command = ["key" => "givecredits", "data" => ["credits" => $amount, "user_id" => $user_id]];
        $command = json_encode($command);
        $this->sendCommand($command);
    }
}


?>