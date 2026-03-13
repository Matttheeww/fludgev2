<?php
    $this->Title = 'Me';

    if(Users::$Session->GetFromDb('online') == "0")
    {
        // Those actions can only be executed if user is NOT logged in.
        if(isset($_POST['claim']))
        {
            $user_id = Users::$Session->GetFromDb('id');
            $diamond_amount = Users::$Session->GetFromDb('referrals') * 2;
            CMS::$SQL->Query("UPDATE users_currency SET amount = amount + '$diamond_amount' WHERE user_id = '$user_id' AND type = '5' ");
            CMS::$SQL->Query("UPDATE users SET referrals = '0' WHERE id = '$user_id'");

            Site::Redirect('/me');
        }
    }

    $this->Define('stats_furni', CMS::$SQL->query('SELECT id FROM catalog_items')->num_rows);
    $this->Define('banned_users', CMS::$SQL->query('SELECT id FROM bans')->num_rows);
    $this->Define('rooms', CMS::$SQL->query('SELECT id FROM rooms')->num_rows);
    $this->Define('users', CMS::$SQL->query('SELECT id FROM users')->num_rows);

    $this->Define('User_motto', htmlspecialchars(Users::$Session->GetFromDb('motto')));
    $this->Define('User_look', Users::$Session->GetFromDb('look'));

    $this->Define('User_credits', Users::$Session->GetFromDb('credits'));
    $this->Define('User_diamonds', Users::Currency('5'));
    $this->Define('User_duckets', Users::Currency('0'));

    $this->Define('User_referrals', Users::$Session->GetFromDb('referrals'));
    $this->Define('User_referrals_earnings', Users::$Session->GetFromDb('referrals') * 2);

    $this->LoadTpl('page');
?>