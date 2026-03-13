<?php
$imagearray = '';

$root = $_SERVER['DOCUMENT_ROOT'];
$promo = '/core/assets/news_images/';
$img_extentions = Array('png', 'jpg', 'gif');

foreach (glob($root.$promo.'*') as $filename)
{
    if (in_array(pathinfo($filename, PATHINFO_EXTENSION), $img_extentions))
    {
        $filename = basename($filename);
        $imagearray .= '<div class="col-md-6"><img class="newsimage" style="width: 100%;" src="'. $promo.$filename .'" /></div>';
    }
}
echo ($imagearray);
?>