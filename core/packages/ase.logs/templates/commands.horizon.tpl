<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Command chatlogs</li>
</ol>

<div class="container-fluid">
    <div class="card">
        <div class="card-body">
            <table id="table" class="table table-striped table-bordered" width="100%" style="overflow-x: scroll" cellspacing="0">
                        <thead>
                        <tr>
                            <th>Username</th>
                            <th>Command</th>
                            <th>Parameters</th>
                            <th>Success</th>
                            <th>Date</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php
                        $SQL1 = CMS::$SQL->Query("SELECT * FROM commandlogs ORDER BY timestamp DESC LIMIT 1000");
                        while ($SQL1R = $SQL1->fetch_object()) {
                            echo '
                                 <tr>
                                    <td>'.Users::Id2Name($SQL1R->user_id).'</td>
                                    <td>'.htmlspecialchars($SQL1R->command).'</td>
                                    <td>'.htmlspecialchars($SQL1R->params).'</td>
                                    <td>'.htmlspecialchars($SQL1R->succes).'</td>
                                    <td>'.Site::Date($SQL1R->timestamp).'</td>
                                </tr>
                                ';
                        }
                        ?>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</section>
</div>