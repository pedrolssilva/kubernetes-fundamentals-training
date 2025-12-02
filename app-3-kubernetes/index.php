<html>
    <head>
        MyApp PHP 1.0
    </head>
    <body>
        <h1>AMyApp PHP 1.0</h1>

        <?php
        echo gethostname();
        echo "<br>";
        echo $_SERVER['REMOTE_ADDR'];
        echo "<br>";
        echo date('Y-m-d H:i:s');
        ?>
    </body>
</html>