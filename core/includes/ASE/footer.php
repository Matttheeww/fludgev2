</main>
</div>
<footer class="app-footer">
    <div>
        $SitenameASE
        <span>&copy; 2018 <a href="https://www.lebbo.pw/" target="_blank">HorizonCMS</a>.</span>
    </div>
    <div class="ml-auto">
        <span>Made with <i class="fa fa-heart" style="color:red;"></i> and lots of <i class="fa fa-coffee" style="color:grey;"></i>.</span>
    </div>
</footer>

<!-- Bootstrap and necessary plugins-->
<script src="/core/assets/core-ui/node_modules/pace-progress/pace.min.js"></script>
<script src="/core/assets/core-ui/node_modules/perfect-scrollbar/dist/perfect-scrollbar.min.js"></script>
<script src="/core/assets/core-ui/node_modules/@coreui/coreui-pro/dist/js/coreui.min.js"></script>
<script src="/core/assets/core-ui/js/main.js"></script>
<script src="/core/assets/core-ui/node_modules/chart.js/dist/Chart.min.js"></script>
<script src="/core/assets/core-ui/node_modules/datatables.net/js/jquery.dataTables.js"></script>
<script src="/core/assets/core-ui/node_modules/datatables.net-bs4/js/dataTables.bootstrap4.js"></script>
<script src="/core/assets/core-ui/js/datatables.js"></script>
<script src="/core/assets/core-ui/node_modules/select2/dist/js/select2.min.js"></script>
<script src="https://cdn.ckeditor.com/4.11.1/standard/ckeditor.js"></script>

<script>
    $('.table').DataTable();
    $('.table').attr('style', 'border-collapse: collapse !important');

    var pieChart = new Chart($('#online-stats'), {
        type: 'pie',
        data: {
            labels: ['Offline', 'Online'],
            datasets: [{
                data: [<?php echo CMS::$SQL->Query("SELECT id FROM users WHERE online = '0';")->num_rows; ?>, <?php echo CMS::$SQL->Query("SELECT id FROM users WHERE online = '1';")->num_rows; ?>],
                backgroundColor: ['#FF6384', '#36A2EB'],
                hoverBackgroundColor: ['#FF6384', '#36A2EB']
            }]
        },
        options: {
            responsive: true
        }
    });

    CKEDITOR.replace( 'editor' );
</script>