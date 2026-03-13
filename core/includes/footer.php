<div class="clearfix"></div>
<br />
<br />

<script src="/core/assets/js/bootstrap.bundle.min.js"></script>

<script>
    $(function () {
        $('[data-toggle="tooltip"]').tooltip()
    })
</script>

<?php

//if(Users::SessionHasRank(1)) {
//    CMS::$SQL->Insert('website_log', Array(
//        'value' => 'page visit: /'.Site::Url(),
//        'ip_address' => CMS::GetIpAddress(),
//        'timestamp' => time(),
//        'user_id' => Users::$Session->GetFromDb('id')
//    ));
//} else {
//    CMS::$SQL->Insert('website_log', Array(
//        'value' => 'page visit: /'.Site::Url(),
//        'ip_address' => CMS::GetIpAddress(),
//        'timestamp' => time(),
//        'user_id' => '0'
//    ));
//}

?>