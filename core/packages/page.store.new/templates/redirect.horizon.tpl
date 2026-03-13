<form method="post" action="">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
            </div>
            <div class="col-md-3">

            </div>
            <div class="col-md-6">
                <div class="card">
                    <div class="card-body">
                        <center><img src="/core/assets/images/logo.png" /></center>
                        <hr />
                        <?php echo AlertNoTitle::Info('You are being redirected in <span id="count">4</span> seconds...'); ?>
                        <?php if(isset($_GET['step']) && $_GET['step'] == '1') { ?>
                            <script>
                                $(document).ready(function () {
                                    window.setTimeout(function () {
                                        location.href = "/store/redirect?step=2";
                                    }, 4000);
                                });
                            </script>
                        <?php } ?>
                    </div>
                </div>
            </div>
            <div class="col-md-3">

            </div>
        </div>
    </div>
</form>

<script type="text/javascript">

    window.onload = function(){

        (function(){
            var counter = 4;

            setInterval(function() {
                counter--;
                if (counter >= 0) {
                    span = document.getElementById("count");
                    span.innerHTML = counter;
                }
                // Display 'counter' wherever you want to display it.
                if (counter === 0) {
                    //    alert('this is where it happens');
                    clearInterval(counter);
                }

            }, 1000);

        })();

    }

</script>