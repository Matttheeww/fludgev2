<?php
if(Users::SessionHasRank(1)) {
    if(Users::$Session->GetFromDb('theme') == 'default') {
        echo '<link rel="stylesheet" href="/core/assets/css/bootstrap.min.css"/>';
    } else {
        echo '<link rel="stylesheet" href="https://bootswatch.com/4/'.Users::$Session->GetFromDb('theme').'/bootstrap.min.css">';
    }
} else {
    echo '<link rel="stylesheet" href="/core/assets/css/bootstrap.min.css"/>';
}
?>

<style>
    body {
        overflow-x:hidden!important;
    }
</style>
<link rel="stylesheet" href="/core/assets/css/custom.css"/>
<link rel="stylesheet" href="/core/assets/css/app.css?v=<?php echo time();?>"/>
<link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.4.2/css/all.css" integrity="sha384-/rXc/GQVaYpyDdyxK+ecHPVYJSN9bmVFBvjA/9eOB+pb3F2w2N6fc5qB9Ew5yIns" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/flag-icon-css/3.1.0/css/flag-icon.min.css" />

<script
        src="https://code.jquery.com/jquery-3.3.1.min.js"
        integrity="sha256-FgpCb/KJQlLNfOu91ta32o/NMZxltwRo8QtmkMRdAu8="
        crossorigin="anonymous"></script>

        