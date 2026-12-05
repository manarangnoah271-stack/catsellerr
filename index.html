<?php
$friendName = "Cat Seller";

// =========================================
// 1. MYSQLI CONNECTION & SCHEMA SETUP
// =========================================
$dbHost = "localhost";
$dbUser = "root";
$dbPass = "";
$dbName = "cat_seller_space";

$baseDir = __DIR__;
$memoryUploadDir = $baseDir . "/uploads/memories";
if (!is_dir($memoryUploadDir)) {
    mkdir($memoryUploadDir, 0775, true);
}

$statusMessage = "";
$statusType = "info";
$dbError = "";

function extractYouTubeVideoId(string $url): ?string {
    $trimmed = trim($url);
    if ($trimmed === "") {
        return null;
    }
    $parts = @parse_url($trimmed);
    if (!is_array($parts)) {
        return null;
    }
    $scheme = strtolower($parts["scheme"] ?? "");
    if (!in_array($scheme, ["http", "https"], true)) {
        return null;
    }
    $host = strtolower($parts["host"] ?? "");
    $host = preg_replace('/^www\./', '', $host);

    $videoId = "";
    if ($host === "youtu.be") {
        $pathSegs = explode("/", trim($parts["path"] ?? "", "/"));
        $videoId = $pathSegs[0] ?? "";
    } elseif ($host === "youtube.com" || $host === "m.youtube.com" || $host === "music.youtube.com") {
        $path = trim($parts["path"] ?? "", "/");
        if ($path === "watch") {
            parse_str($parts["query"] ?? "", $queryArgs);
            $videoId = (string)($queryArgs["v"] ?? "");
        } elseif (strpos($path, "embed/") === 0 || strpos($path, "shorts/") === 0 || strpos($path, "v/") === 0) {
            $segs = explode("/", $path);
            $videoId = $segs[1] ?? "";
        }
    }

    if (preg_match('/^[A-Za-z0-9_-]{11}$/', $videoId)) {
        return $videoId;
    }
    return null;
}

$mysqli = @new mysqli($dbHost, $dbUser, $dbPass);
if ($mysqli->connect_errno) {
    $dbError = "Database connection unavailable: " . $mysqli->connect_error;
} else {
    $mysqli->set_charset("utf8mb4");
    $mysqli->query("CREATE DATABASE IF NOT EXISTS `" . $mysqli->real_escape_string($dbName) . "` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
    if (!$mysqli->select_db($dbName)) {
        $dbError = "Could not select database '" . $dbName . "'.";
    } else {
        $createMemoriesSql = "CREATE TABLE IF NOT EXISTS memories (
            id INT AUTO_INCREMENT PRIMARY KEY,
            title VARCHAR(180) NOT NULL,
            description TEXT NOT NULL,
            image_path VARCHAR(255) NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";

        $createMusicSql = "CREATE TABLE IF NOT EXISTS music_settings (
            id INT PRIMARY KEY,
            title VARCHAR(180) NOT NULL,
            artist VARCHAR(180) NOT NULL,
            youtube_url VARCHAR(500) NOT NULL,
            youtube_id VARCHAR(32) NOT NULL,
            updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";

        if (!$mysqli->query($createMemoriesSql) || !$mysqli->query($createMusicSql)) {
            $dbError = "Table setup error: " . $mysqli->error;
        } else {
            // Seed default song (Bruno Mars - Count on Me) if row id=1 does not exist yet
            $defaultTitle = "Count on Me";
            $defaultArtist = "Bruno Mars";
            $defaultUrl = "https://www.youtube.com/watch?v=6k8cpUkKK4c";
            $defaultVid = "6k8cpUkKK4c";

            $checkSong = $mysqli->prepare("SELECT id FROM music_settings WHERE id = 1");
            if ($checkSong) {
                $checkSong->execute();
                $songRes = $checkSong->get_result();
                $exists = $songRes && $songRes->num_rows > 0;
                $checkSong->close();

                if (!$exists) {
                    $insSong = $mysqli->prepare("INSERT INTO music_settings (id, title, artist, youtube_url, youtube_id) VALUES (1, ?, ?, ?, ?)");
                    if ($insSong) {
                        $insSong->bind_param("ssss", $defaultTitle, $defaultArtist, $defaultUrl, $defaultVid);
                        $insSong->execute();
                        $insSong->close();
                    }
                }
            }

            // Seed starter memories only when memories table is empty
            $countRes = $mysqli->query("SELECT COUNT(*) AS total FROM memories");
            $countRow = $countRes ? $countRes->fetch_assoc() : ["total" => 0];
            if ((int)$countRow["total"] === 0) {
                $seeds = [
                    [
                        "Little Moments",
                        "The quiet, effortless conversations that turn an ordinary day into a good one.",
                        "images/memory1.jpg"
                    ],
                    [
                        "Good Times",
                        "The moments that bring an instant smile whenever they cross my mind.",
                        "images/memory2.jpg"
                    ],
                    [
                        "Unforgettable",
                        "Little things worth keeping—thank you for making every memory brighter.",
                        "images/memory3.jpg"
                    ]
                ];
                $seedStmt = $mysqli->prepare("INSERT INTO memories (title, description, image_path) VALUES (?, ?, ?)");
                if ($seedStmt) {
                    foreach ($seeds as $s) {
                        $seedStmt->bind_param("sss", $s[0], $s[1], $s[2]);
                        $seedStmt->execute();
                    }
                    $seedStmt->close();
                }
            }
        }
    }
}

// =========================================
// 2. POST HANDLERS (POST / REDIRECT / GET)
// =========================================
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $action = $_POST["action"] ?? "";
    $cleanUrl = strtok($_SERVER["REQUEST_URI"], "?");

    if ($action === "update_song") {
        if ($dbError !== "" || !$mysqli || $mysqli->connect_errno) {
            header("Location: " . $cleanUrl . "?notice=db_fail#music");
            exit;
        }

        $songTitle = trim((string)($_POST["song_title"] ?? ""));
        $artistName = trim((string)($_POST["artist_name"] ?? ""));
        $youtubeUrl = trim((string)($_POST["youtube_url"] ?? ""));

        if ($songTitle === "" || $artistName === "") {
            header("Location: " . $cleanUrl . "?notice=missing_song_fields#music");
            exit;
        }

        $videoId = extractYouTubeVideoId($youtubeUrl);
        if ($videoId === null) {
            header("Location: " . $cleanUrl . "?notice=invalid_yt_url#music");
            exit;
        }

        if (mb_strlen($songTitle) > 180) {
            $songTitle = mb_substr($songTitle, 0, 180);
        }
        if (mb_strlen($artistName) > 180) {
            $artistName = mb_substr($artistName, 0, 180);
        }
        if (mb_strlen($youtubeUrl) > 500) {
            $youtubeUrl = mb_substr($youtubeUrl, 0, 500);
        }

        $updStmt = $mysqli->prepare("INSERT INTO music_settings (id, title, artist, youtube_url, youtube_id) VALUES (1, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE title = VALUES(title), artist = VALUES(artist), youtube_url = VALUES(youtube_url), youtube_id = VALUES(youtube_id)");
        if ($updStmt) {
            $updStmt->bind_param("ssss", $songTitle, $artistName, $youtubeUrl, $videoId);
            $ok = $updStmt->execute();
            $updStmt->close();

            if ($ok) {
                header("Location: " . $cleanUrl . "?notice=song_saved#music");
                exit;
            }
        }

        header("Location: " . $cleanUrl . "?notice=db_fail#music");
        exit;
    }

    if ($action === "upload_memory") {
        if ($dbError !== "" || !$mysqli || $mysqli->connect_errno) {
            header("Location: " . $cleanUrl . "?notice=db_fail#memories");
            exit;
        }

        $title = trim((string)($_POST["memory_title"] ?? ""));
        $description = trim((string)($_POST["memory_description"] ?? ""));

        if ($title === "") {
            header("Location: " . $cleanUrl . "?notice=missing_title#memories");
            exit;
        }
        if ($description === "") {
            $description = "A special moment kept in this sky-blue space.";
        }
        if (mb_strlen($title) > 180) {
            $title = mb_substr($title, 0, 180);
        }

        if (!isset($_FILES["memory_photo"]) || !is_array($_FILES["memory_photo"])) {
            header("Location: " . $cleanUrl . "?notice=no_file#memories");
            exit;
        }

        $uploadErr = (int)$_FILES["memory_photo"]["error"];
        if ($uploadErr !== UPLOAD_ERR_OK) {
            header("Location: " . $cleanUrl . "?notice=upload_err#memories");
            exit;
        }

        $tmpPath = (string)$_FILES["memory_photo"]["tmp_name"];
        $fileSize = (int)$_FILES["memory_photo"]["size"];
        $origName = (string)$_FILES["memory_photo"]["name"];
        $ext = strtolower(pathinfo($origName, PATHINFO_EXTENSION));

        $allowedExt = ["jpg", "jpeg", "png", "webp", "gif"];
        $allowedMime = ["image/jpeg", "image/png", "image/webp", "image/gif"];
        $maxBytes = 5 * 1024 * 1024; // 5 MB

        $finfo = finfo_open(FILEINFO_MIME_TYPE);
        $detectedMime = $finfo ? finfo_file($finfo, $tmpPath) : "";
        if ($finfo) {
            finfo_close($finfo);
        }

        $imgInfo = @getimagesize($tmpPath);

        if (
            !in_array($ext, $allowedExt, true) ||
            !in_array($detectedMime, $allowedMime, true) ||
            $imgInfo === false
        ) {
            header("Location: " . $cleanUrl . "?notice=bad_type#memories");
            exit;
        }

        if ($fileSize <= 0 || $fileSize > $maxBytes) {
            header("Location: " . $cleanUrl . "?notice=too_large#memories");
            exit;
        }

        $safeFileName = "mem_" . bin2hex(random_bytes(8)) . "." . $ext;
        $targetAbsPath = $memoryUploadDir . "/" . $safeFileName;
        $targetRelPath = "uploads/memories/" . $safeFileName;

        if (!move_uploaded_file($tmpPath, $targetAbsPath)) {
            header("Location: " . $cleanUrl . "?notice=move_fail#memories");
            exit;
        }

        $insertStmt = $mysqli->prepare("INSERT INTO memories (title, description, image_path) VALUES (?, ?, ?)");
        if ($insertStmt) {
            $insertStmt->bind_param("sss", $title, $description, $targetRelPath);
            $ok = $insertStmt->execute();
            $insertStmt->close();

            if ($ok) {
                header("Location: " . $cleanUrl . "?notice=saved#memories");
                exit;
            }
        }

        if (file_exists($targetAbsPath)) {
            @unlink($targetAbsPath);
        }
        header("Location: " . $cleanUrl . "?notice=db_fail#memories");
        exit;
    }
}

$noticeCode = $_GET["notice"] ?? "";
switch ($noticeCode) {
    case "saved":
        $statusMessage = "New memory photo saved and added to the gallery.";
        $statusType = "success";
        break;
    case "song_saved":
        $statusMessage = "Music player updated with your new YouTube track.";
        $statusType = "success";
        break;
    case "missing_song_fields":
        $statusMessage = "Please enter both a song title and an artist name.";
        $statusType = "error";
        break;
    case "invalid_yt_url":
        $statusMessage = "Please enter a valid YouTube video link (watch, youtu.be, shorts, or embed).";
        $statusType = "error";
        break;
    case "missing_title":
        $statusMessage = "Please enter a title for the memory.";
        $statusType = "error";
        break;
    case "no_file":
    case "upload_err":
        $statusMessage = "Please choose a valid photo file to upload.";
        $statusType = "error";
        break;
    case "bad_type":
        $statusMessage = "Unsupported image type. Use JPG, PNG, WEBP, or GIF.";
        $statusType = "error";
        break;
    case "too_large":
        $statusMessage = "Photo size must be 5 MB or smaller.";
        $statusType = "error";
        break;
    case "move_fail":
        $statusMessage = "Unable to store the uploaded photo in uploads/memories/.";
        $statusType = "error";
        break;
    case "db_fail":
        $statusMessage = "Database operation could not be completed.";
        $statusType = "error";
        break;
}

// =========================================
// 3. LOAD CURRENT SONG & MEMORIES FROM MYSQLI
// =========================================
$currentSong = [
    "title" => "Count on Me",
    "artist" => "Bruno Mars",
    "youtube_url" => "https://www.youtube.com/watch?v=6k8cpUkKK4c",
    "youtube_id" => "6k8cpUkKK4c"
];

$memories = [];
if ($dbError === "" && $mysqli && !$mysqli->connect_errno) {
    $songStmt = $mysqli->prepare("SELECT title, artist, youtube_url, youtube_id FROM music_settings WHERE id = 1 LIMIT 1");
    if ($songStmt) {
        $songStmt->execute();
        $sRes = $songStmt->get_result();
        if ($sRow = $sRes->fetch_assoc()) {
            $verifiedVid = extractYouTubeVideoId((string)$sRow["youtube_url"]) ?? (string)$sRow["youtube_id"];
            if ($verifiedVid !== null && preg_match('/^[A-Za-z0-9_-]{11}$/', $verifiedVid)) {
                $currentSong = [
                    "title" => (string)$sRow["title"],
                    "artist" => (string)$sRow["artist"],
                    "youtube_url" => (string)$sRow["youtube_url"],
                    "youtube_id" => $verifiedVid
                ];
            }
        }
        $songStmt->close();
    }

    $selectStmt = $mysqli->prepare("SELECT id, title, description, image_path, created_at FROM memories ORDER BY id DESC");
    if ($selectStmt) {
        $selectStmt->execute();
        $result = $selectStmt->get_result();
        while ($row = $result->fetch_assoc()) {
            $memories[] = $row;
        }
        $selectStmt->close();
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>A Little Appreciation for <?php echo htmlspecialchars($friendName); ?></title>

    <style>
        :root {
            --sky-deep: #4A90B8;
            --sky-mid: #7DC5E8;
            --sky-baby: #C2E8FB;
            --petal-white: #F8FDFF;
            --bg-main: #F4FAFF;
            --bg-soft: #EAF6FF;
            --text-main: #34495E;
            --text-muted: #647D8F;
            --center-yellow: #F7DC79;
            --center-amber: #D4A437;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
            max-width: 100%;
            overflow-x: clip;
        }

        body {
            background: var(--bg-main);
            color: var(--text-main);
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            max-width: 100%;
            overflow-x: clip;
            position: relative;
        }

        h1,
        h2,
        h3,
        .logo {
            font-family: Georgia, "Times New Roman", serif;
        }

        img {
            max-width: 100%;
            height: auto;
        }

        /* =========================================
           CSS-GENERATED 3D FLOWERS (~25% LARGER)
        ========================================= */
        .flower-3d-object {
            --f-size: 120px;
            --petal-total: 8;
            position: relative;
            width: var(--f-size);
            height: var(--f-size);
            perspective: 840px;
            transform-style: preserve-3d;
            pointer-events: none;
            user-select: none;
            flex-shrink: 0;
        }

        .flower-3d-assembly {
            position: relative;
            width: 100%;
            height: 100%;
            transform-style: preserve-3d;
        }

        .flower-petal-pivot {
            position: absolute;
            inset: 0;
            transform-style: preserve-3d;
            transform: rotateZ(calc(var(--idx) * (360deg / var(--petal-total))));
        }

        .flower-petal-blade {
            position: absolute;
            top: 2.5%;
            left: 50%;
            width: calc(var(--f-size) * 0.31);
            height: calc(var(--f-size) * 0.47);
            margin-left: calc(var(--f-size) * -0.155);
            transform-origin: 50% 104%;
            transform: rotateX(24deg) rotateY(calc(var(--idx) * 4.5deg)) translateZ(calc(var(--f-size) * 0.04));
            border-radius: 56% 56% 42% 42% / 74% 74% 24% 24%;
            background: linear-gradient(
                180deg,
                var(--petal-white) 0%,
                var(--sky-baby) 44%,
                var(--sky-mid) 84%,
                var(--sky-deep) 100%
            );
            box-shadow:
                inset 0 2px 6px rgba(255, 255, 255, 0.92),
                inset 0 -5px 9px rgba(49, 112, 150, 0.28),
                0 7px 14px rgba(42, 95, 128, 0.18);
        }

        .flower-petal-pivot:nth-child(even) .flower-petal-blade {
            transform: rotateX(34deg) rotateY(calc(var(--idx) * -4.5deg)) translateZ(calc(var(--f-size) * 0.07));
            background: linear-gradient(
                180deg,
                #FFFFFF 0%,
                #D4EEFC 48%,
                #8ACBEC 88%,
                #5197C0 100%
            );
        }

        .flower-petal-blade::before {
            content: "";
            position: absolute;
            top: 15%;
            left: 50%;
            width: 2px;
            height: 60%;
            transform: translateX(-50%);
            border-radius: 99px;
            background: linear-gradient(to bottom, rgba(255, 255, 255, 0.78), rgba(74, 144, 184, 0.16));
        }

        .flower-center-disk {
            position: absolute;
            top: 50%;
            left: 50%;
            width: calc(var(--f-size) * 0.25);
            height: calc(var(--f-size) * 0.25);
            margin-top: calc(var(--f-size) * -0.125);
            margin-left: calc(var(--f-size) * -0.125);
            border-radius: 50%;
            transform: translateZ(calc(var(--f-size) * 0.125));
            background: radial-gradient(
                circle at 34% 30%,
                #FFFAD6 0%,
                var(--center-yellow) 58%,
                var(--center-amber) 100%
            );
            box-shadow:
                0 5px 11px rgba(44, 88, 116, 0.26),
                inset 0 2px 4px rgba(255, 255, 255, 0.88);
        }

        .flower-center-disk::after {
            content: "";
            position: absolute;
            inset: 22%;
            border-radius: 50%;
            border: 1px dashed rgba(138, 98, 16, 0.45);
        }

        /* =========================================
           AMBIENT FLOATING 3D FLOWERS (DEPTH & EDGE-SAFE)
        ========================================= */
        .ambient-flower-field {
            position: fixed;
            inset: 0;
            pointer-events: none;
            z-index: 1;
            overflow: hidden;
        }

        .ambient-3d-node {
            position: absolute;
            opacity: var(--f-opacity, 0.34);
            transform: scale(var(--f-depth, 1));
            will-change: transform;
            animation: ambientFlowerFloat var(--float-dur, 22s) ease-in-out var(--float-delay, 0s) infinite;
        }

        @keyframes ambientFlowerFloat {
            0% {
                transform: scale(var(--f-depth, 1)) translate3d(0, 0, 0) rotateX(15deg) rotateY(-16deg) rotateZ(0deg);
            }
            33% {
                transform: scale(var(--f-depth, 1)) translate3d(14px, -18px, 16px) rotateX(25deg) rotateY(15deg) rotateZ(12deg);
            }
            66% {
                transform: scale(var(--f-depth, 1)) translate3d(-12px, -8px, 8px) rotateX(11deg) rotateY(10deg) rotateZ(-10deg);
            }
            100% {
                transform: scale(var(--f-depth, 1)) translate3d(0, 0, 0) rotateX(15deg) rotateY(-16deg) rotateZ(0deg);
            }
        }

        header,
        section,
        footer,
        .status-banner {
            position: relative;
            z-index: 2;
        }

        /* =========================================
           SLIGHTLY BIGGER 3D SECTION BLOOM TRANSITION
        ========================================= */
        #section-flower-transition {
            position: fixed;
            inset: 0;
            z-index: 9500;
            pointer-events: none;
            opacity: 0;
            visibility: hidden;
            perspective: 1200px;
            background: radial-gradient(
                circle at center,
                rgba(244, 250, 255, 0.62) 0%,
                rgba(194, 232, 251, 0.24) 68%,
                rgba(244, 250, 255, 0) 100%
            );
            transition: opacity 0.45s ease, visibility 0.45s ease;
        }

        #section-flower-transition.is-running {
            opacity: 1;
            visibility: visible;
        }

        .transition-flower-item {
            position: absolute;
            transform-style: preserve-3d;
            will-change: transform, opacity;
            animation: transitionFlowerBloom var(--t-dur, 1.05s) cubic-bezier(0.22, 1, 0.36, 1) forwards;
        }

        @keyframes transitionFlowerBloom {
            0% {
                opacity: 0;
                transform: translate(-50%, -50%) scale(calc(0.32 * var(--t-depth, 1))) rotateX(36deg) rotateY(-24deg) rotateZ(0deg);
            }
            45% {
                opacity: 0.92;
                transform: translate(-50%, -50%) scale(calc(1.25 * var(--t-depth, 1))) rotateX(16deg) rotateY(18deg) rotateZ(26deg);
            }
            100% {
                opacity: 0;
                transform: translate(-50%, -50%) scale(calc(1.68 * var(--t-depth, 1))) rotateX(6deg) rotateY(38deg) rotateZ(58deg);
            }
        }

        .transition-petal-burst {
            position: fixed;
            width: var(--tp-w, 20px);
            height: var(--tp-h, 30px);
            border-radius: 56% 56% 42% 42% / 74% 74% 24% 24%;
            background: linear-gradient(180deg, #FFFFFF 0%, #C2E8FB 52%, #59A1C9 100%);
            box-shadow: 0 5px 12px rgba(49, 112, 150, 0.2);
            pointer-events: none;
            z-index: 9400;
            will-change: transform, opacity;
            animation: clickPetalFloat var(--tp-dur, 2.7s) ease-out forwards;
        }

        @keyframes clickPetalFloat {
            0% {
                opacity: 0.92;
                transform: translate3d(0, 0, 0) rotateX(22deg) rotateY(0deg) rotateZ(0deg) scale(0.95);
            }
            55% {
                opacity: 0.84;
                transform: translate3d(var(--tp-dx, 26px), -95px, 22px) rotateX(46deg) rotateY(180deg) rotateZ(48deg) scale(1.12);
            }
            100% {
                opacity: 0;
                transform: translate3d(calc(var(--tp-dx, 26px) * 1.35), 130px, 0) rotateX(70deg) rotateY(340deg) rotateZ(92deg) scale(0.88);
            }
        }

        /* =========================================
           INTRO OVERLAY WITH 3D FLOWERS
        ========================================= */
        #intro-overlay {
            position: fixed;
            inset: 0;
            background: radial-gradient(circle at center, #F9FDFF 0%, #D7EEFA 100%);
            z-index: 9999;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 20px;
            perspective: 1000px;
            transition: opacity 0.85s ease, transform 0.85s cubic-bezier(0.77, 0, 0.175, 1), visibility 0.85s ease;
        }

        #intro-overlay.opened {
            opacity: 0;
            transform: scale(1.06) translateZ(50px);
            visibility: hidden;
            pointer-events: none;
        }

        .intro-bloom-stage {
            position: relative;
            width: 310px;
            height: 225px;
            margin-bottom: 18px;
            display: flex;
            justify-content: center;
            align-items: center;
            transform-style: preserve-3d;
        }

        .intro-center-flower {
            --f-size: 180px;
            --petal-total: 8;
            z-index: 3;
            animation: introCenterMotion 4.8s ease-in-out infinite;
        }

        .intro-left-flower {
            --f-size: 108px;
            --petal-total: 6;
            position: absolute;
            left: 8px;
            bottom: 12px;
            z-index: 2;
            animation: introSideLeft 4.2s ease-in-out infinite;
        }

        .intro-right-flower {
            --f-size: 114px;
            --petal-total: 7;
            position: absolute;
            right: 8px;
            top: 6px;
            z-index: 2;
            animation: introSideRight 5s ease-in-out infinite;
        }

        .intro-label-pill {
            position: absolute;
            bottom: 2px;
            right: 16px;
            background: #FFFDF9;
            border: 1.5px dashed #7CC4E8;
            color: #3B7A9E;
            font-style: italic;
            font-size: 12px;
            padding: 6px 14px;
            border-radius: 20px;
            transform: rotate(-4deg);
            box-shadow: 0 6px 14px rgba(74, 144, 184, 0.18);
            z-index: 5;
        }

        @keyframes introCenterMotion {
            0%, 100% { transform: translateY(0px) rotateX(18deg) rotateY(-12deg) scale(1); }
            50% { transform: translateY(-8px) rotateX(26deg) rotateY(14deg) scale(1.04); }
        }

        @keyframes introSideLeft {
            0%, 100% { transform: translateY(0px) rotateX(14deg) rotateZ(-14deg); }
            50% { transform: translateY(-7px) rotateX(22deg) rotateZ(-6deg); }
        }

        @keyframes introSideRight {
            0%, 100% { transform: translateY(0px) rotateX(14deg) rotateZ(14deg); }
            50% { transform: translateY(-8px) rotateX(22deg) rotateZ(22deg); }
        }

        .intro-title {
            font-size: clamp(24px, 5.5vw, 34px);
            color: #346F91;
            font-weight: normal;
            margin-bottom: 10px;
        }

        .intro-sub {
            color: var(--text-muted);
            font-size: 14px;
            margin-bottom: 26px;
            letter-spacing: 0.4px;
            max-width: 380px;
        }

        .open-btn {
            min-height: 44px;
            padding: 13px 32px;
            background: linear-gradient(135deg, #5BA4CF 0%, #3B7A9E 100%);
            color: #FFFFFF;
            border: 2px solid #FFFDF9;
            border-radius: 30px;
            font-size: 14px;
            letter-spacing: 0.8px;
            cursor: pointer;
            box-shadow: 0 10px 22px rgba(59, 122, 158, 0.32);
            transform-style: preserve-3d;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .open-btn:hover {
            transform: translateY(-3px) rotateX(8deg) scale(1.03);
        }

        /* =========================================
           NAVIGATION & MOBILE HAMBURGER MENU
        ========================================= */
        header {
            padding: 14px 6%;
            position: sticky;
            top: 0;
            background: rgba(244, 250, 255, 0.94);
            backdrop-filter: blur(8px);
            z-index: 120;
            border-bottom: 1px solid rgba(135, 206, 235, 0.3);
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .logo {
            font-size: clamp(20px, 4.5vw, 24px);
            color: var(--sky-deep);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            font-weight: normal;
            text-decoration: none;
        }

        .logo-flower-3d {
            --f-size: 34px;
            --petal-total: 6;
        }

        .hamburger-btn {
            display: none;
            min-width: 44px;
            min-height: 44px;
            padding: 8px;
            background: #FFFFFF;
            border: 1.5px solid #B7DEF5;
            border-radius: 12px;
            cursor: pointer;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            gap: 5px;
            transition: background-color 0.25s ease, border-color 0.25s ease;
        }

        .hamburger-btn:hover {
            background: var(--bg-soft);
            border-color: var(--sky-deep);
        }

        .hamburger-line {
            width: 20px;
            height: 2px;
            background: #346F91;
            border-radius: 99px;
            transition: transform 0.3s ease, opacity 0.25s ease;
        }

        .hamburger-btn.is-open .hamburger-line:nth-child(1) {
            transform: translateY(7px) rotate(45deg);
        }

        .hamburger-btn.is-open .hamburger-line:nth-child(2) {
            opacity: 0;
        }

        .hamburger-btn.is-open .hamburger-line:nth-child(3) {
            transform: translateY(-7px) rotate(-45deg);
        }

        .nav-links {
            display: flex;
            gap: 22px;
            list-style: none;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: #42596B;
            font-size: 14px;
            font-weight: 500;
            padding: 8px 6px;
            min-height: 40px;
            display: inline-flex;
            align-items: center;
            transition: color 0.25s ease, transform 0.25s ease;
        }

        .nav-links a:hover {
            color: var(--sky-deep);
            transform: translateY(-1px);
        }

        .status-banner {
            max-width: 1040px;
            margin: 18px auto 0;
            padding: 12px 18px;
            border-radius: 12px;
            font-size: 13.5px;
            text-align: center;
            animation: bloomNoteReveal 0.35s ease;
        }

        .status-banner.success {
            background: #E4F5EC;
            color: #235E3F;
            border: 1px solid #A7D8BE;
        }

        .status-banner.error {
            background: #FDE8E8;
            color: #9B2C2C;
            border: 1px solid #F5B7B1;
        }

        .status-banner.info {
            background: #E5F3FC;
            color: #2B5F7D;
            border: 1px solid #B7DEF5;
        }

        /* =========================================
           HERO SECTION
        ========================================= */
        .hero {
            min-height: 74vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 56px 20px;
        }

        .subtitle {
            color: var(--sky-deep);
            font-size: 11px;
            letter-spacing: 3.5px;
            text-transform: uppercase;
            margin-bottom: 16px;
            font-weight: 600;
        }

        .hero h1 {
            font-size: clamp(34px, 7.5vw, 60px);
            font-weight: normal;
            margin-bottom: 18px;
            line-height: 1.18;
            max-width: 100%;
            word-wrap: break-word;
        }

        .hero h1 span {
            color: var(--sky-deep);
            font-style: italic;
        }

        .hero-text {
            max-width: 540px;
            line-height: 1.8;
            color: var(--text-muted);
            font-size: clamp(14px, 3.8vw, 15.5px);
        }

        .hero-actions {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            justify-content: center;
            margin-top: 28px;
            perspective: 800px;
            width: 100%;
            max-width: 680px;
        }

        .btn-primary,
        .btn-secondary {
            min-height: 44px;
            transform-style: preserve-3d;
            transition: transform 0.28s ease, background-color 0.28s ease, color 0.28s ease, box-shadow 0.28s ease;
        }

        .btn-primary {
            padding: 12px 24px;
            background: #87CEEB;
            color: #243B4A;
            font-weight: 600;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            font-size: 14px;
            box-shadow: 0 6px 16px rgba(135, 206, 235, 0.45);
        }

        .btn-primary:hover {
            background: var(--sky-deep);
            color: #FFFFFF;
            transform: translateY(-3px) rotateX(8deg) scale(1.02);
            box-shadow: 0 12px 22px rgba(74, 144, 184, 0.32);
        }

        .btn-secondary {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 11px 20px;
            background: #FFFFFF;
            color: #3B7A9E;
            font-weight: 600;
            font-size: 13.5px;
            border: 1.5px solid #87CEEB;
            border-radius: 30px;
            cursor: pointer;
            box-shadow: 0 5px 14px rgba(74, 144, 184, 0.12);
        }

        .btn-secondary:hover {
            background: var(--bg-soft);
            transform: translateY(-3px) rotateX(8deg) scale(1.02);
            box-shadow: 0 10px 20px rgba(74, 144, 184, 0.22);
        }

        .btn-flower-mini {
            --f-size: 22px;
            --petal-total: 6;
        }

        .small-note {
            margin-top: 22px;
            font-size: 12px;
            color: #8CA8BA;
        }

        /* =========================================
           APPRECIATION & BLOOMING NOTE REVEAL
        ========================================= */
        .appreciation {
            background: var(--bg-soft);
            text-align: center;
            padding: 78px 6%;
            border-top: 1px dashed #B8E0F6;
            border-bottom: 1px dashed #B8E0F6;
        }

        .appreciation h2,
        .memories h2,
        .music-section h2 {
            font-size: clamp(27px, 6vw, 36px);
            font-weight: normal;
            margin-bottom: 14px;
        }

        .appreciation > p:not(.subtitle) {
            max-width: 620px;
            margin: 0 auto 36px;
            line-height: 1.85;
            color: var(--text-muted);
            font-size: 14.5px;
        }

        .envelope-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            max-width: 980px;
            margin: 0 auto;
            perspective: 900px;
        }

        .envelope-card {
            background: #FFFDF9;
            border: 2px dashed #9BD4F0;
            border-radius: 16px;
            padding: 24px 18px;
            cursor: pointer;
            transform-style: preserve-3d;
            transition: transform 0.35s ease, border-color 0.35s ease, box-shadow 0.35s ease;
            box-shadow: 0 8px 20px rgba(74, 144, 184, 0.1);
        }

        .envelope-card:hover {
            transform: translateY(-6px) rotateX(5deg) rotateY(-3deg);
            border-color: var(--sky-deep);
            box-shadow: 0 14px 26px rgba(74, 144, 184, 0.18);
        }

        .card-3d-badge {
            width: 66px;
            height: 66px;
            margin: 0 auto 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            transition: transform 0.45s cubic-bezier(0.22, 1, 0.36, 1);
        }

        .card-3d-badge .flower-3d-object {
            --f-size: 60px;
        }

        .envelope-card:hover .card-3d-badge,
        .envelope-card.active .card-3d-badge {
            transform: rotate(36deg) scale(1.12);
        }

        .envelope-card h3 {
            font-size: 18px;
            color: #3B7A9E;
            font-weight: normal;
            margin-bottom: 8px;
        }

        .envelope-hint {
            font-size: 12px;
            color: #8CA8BA;
        }

        .envelope-content {
            display: none;
            margin-top: 14px;
            padding-top: 14px;
            border-top: 1px solid #E1F1FA;
            font-size: 14px;
            line-height: 1.7;
            color: #4E6778;
        }

        .envelope-card.active .envelope-content {
            display: block;
            animation: bloomNoteReveal 0.55s cubic-bezier(0.22, 1, 0.36, 1) forwards;
            transform-origin: top center;
        }

        .envelope-card.active .envelope-hint {
            display: none;
        }

        @keyframes bloomNoteReveal {
            0% {
                opacity: 0;
                transform: scale(0.88) rotateX(-14deg) translateY(-6px);
            }
            100% {
                opacity: 1;
                transform: scale(1) rotateX(0deg) translateY(0);
            }
        }

        /* =========================================
           MEMORIES GALLERY & TOGGLE UPLOAD FORM
        ========================================= */
        .memories {
            text-align: center;
            padding: 82px 6%;
        }

        .section-description {
            color: var(--text-muted);
            margin-bottom: 26px;
            font-size: 14px;
            line-height: 1.65;
        }

        .memory-controls-bar {
            max-width: 1120px;
            margin: 0 auto 32px;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 16px;
        }

        .toggle-memory-btn {
            min-height: 44px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px 26px;
            background: linear-gradient(135deg, #62B1DB 0%, #3F84AC 100%);
            color: #FFFFFF;
            font-weight: 600;
            font-size: 13.5px;
            border: none;
            border-radius: 30px;
            cursor: pointer;
            box-shadow: 0 8px 18px rgba(63, 132, 172, 0.25);
            transform-style: preserve-3d;
            transition: transform 0.25s ease, box-shadow 0.25s ease, background 0.25s ease;
        }

        .toggle-memory-btn:hover {
            transform: translateY(-2px) rotateX(6deg) scale(1.02);
            box-shadow: 0 12px 22px rgba(63, 132, 172, 0.34);
        }

        .toggle-memory-btn.is-expanded {
            background: linear-gradient(135deg, #7DC5E8 0%, #4A90B8 100%);
        }

        /* Hidden by default on load; toggled smoothly without page reload */
        .upload-drawer {
            display: none;
            width: 100%;
            max-width: 620px;
            background: #FFFDF9;
            border: 2px dashed #9BD4F0;
            border-radius: 18px;
            padding: 22px;
            text-align: left;
            box-shadow: 0 12px 28px rgba(74, 144, 184, 0.14);
        }

        .upload-drawer.is-open {
            display: block;
            animation: bloomNoteReveal 0.4s cubic-bezier(0.22, 1, 0.36, 1) forwards;
        }

        .upload-drawer h3 {
            font-size: 21px;
            font-weight: normal;
            color: #346F91;
            margin-bottom: 6px;
        }

        .upload-drawer p.drawer-sub {
            font-size: 12.5px;
            color: var(--text-muted);
            margin-bottom: 16px;
            line-height: 1.55;
        }

        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 14px;
        }

        .form-field label {
            font-size: 12.5px;
            font-weight: 600;
            color: #3B7A9E;
        }

        .form-field input[type="text"],
        .form-field input[type="url"],
        .form-field input[type="file"],
        .form-field textarea {
            width: 100%;
            min-height: 44px;
            padding: 10px 12px;
            border: 1px solid #C6E4F5;
            border-radius: 10px;
            background: #FFFFFF;
            color: var(--text-main);
            font-family: inherit;
            font-size: 14px;
        }

        .form-field textarea {
            min-height: 84px;
            resize: vertical;
        }

        .drawer-actions {
            display: flex;
            gap: 12px;
            align-items: center;
            margin-top: 8px;
            flex-wrap: wrap;
        }

        .cancel-btn {
            min-height: 44px;
            padding: 11px 22px;
            background: #FFFFFF;
            color: #5A7385;
            border: 1px solid #C6E4F5;
            border-radius: 30px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s ease, color 0.2s ease;
        }

        .cancel-btn:hover {
            background: #EAF6FF;
            color: var(--text-main);
        }

        /* Responsive Memory Gallery: 3 cols desktop, 2 cols tablet/large phone, 1 col small phone */
        .memory-gallery {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 24px;
            max-width: 1140px;
            margin: 0 auto;
            perspective: 1000px;
        }

        .memory-card {
            background: #FFFFFF;
            padding: 14px 14px 20px;
            border-radius: 16px;
            text-align: left;
            transform-style: preserve-3d;
            transition: transform 0.35s ease, box-shadow 0.35s ease, border-color 0.35s ease;
            box-shadow: 0 8px 24px rgba(74, 144, 184, 0.1);
            border: 1px solid #E3F2FD;
            cursor: pointer;
            position: relative;
            min-width: 0;
        }

        .memory-card:hover {
            transform: translateY(-7px) rotateX(4deg) rotateY(-4deg);
            border-color: #9BD4F0;
            box-shadow: 0 18px 32px rgba(74, 144, 184, 0.2);
        }

        .memory-media-wrap {
            position: relative;
            overflow: hidden;
            border-radius: 12px;
            background: #DCEFFC;
            aspect-ratio: 4 / 3;
        }

        .memory-card img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 12px;
            display: block;
            transition: transform 0.4s ease;
        }

        .memory-card:hover img {
            transform: scale(1.03);
        }

        .memory-view-pill {
            position: absolute;
            bottom: 8px;
            right: 8px;
            background: rgba(244, 250, 255, 0.94);
            color: var(--sky-deep);
            font-size: 11px;
            font-weight: 600;
            padding: 4px 11px;
            border-radius: 20px;
            box-shadow: 0 3px 10px rgba(44, 94, 128, 0.14);
        }

        .memory-card h3 {
            margin: 14px 0 6px;
            font-size: clamp(17px, 3.6vw, 20px);
            font-weight: normal;
            color: #2C4A5E;
            overflow-wrap: anywhere;
        }

        .memory-card p {
            color: var(--text-muted);
            font-size: 13.5px;
            line-height: 1.65;
            overflow-wrap: anywhere;
        }

        /* =========================================
           COMPACT SKY-BLUE YOUTUBE MUSIC PLAYER
        ========================================= */
        .music-section {
            background: var(--bg-soft);
            padding: 80px 6%;
            text-align: center;
            border-top: 1px dashed #B8E0F6;
        }

        .music-player-card {
            max-width: 700px;
            width: 100%;
            margin: 0 auto;
            background: #FFFFFF;
            border: 1px solid #D3ECFA;
            border-radius: 20px;
            padding: 22px;
            text-align: left;
            box-shadow: 0 12px 28px rgba(74, 144, 184, 0.12);
            transform-style: preserve-3d;
            transition: transform 0.35s ease, box-shadow 0.35s ease;
        }

        .music-player-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 16px 32px rgba(74, 144, 184, 0.16);
        }

        .music-header-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 14px;
            padding-bottom: 16px;
            border-bottom: 1px solid #E6F3FB;
            margin-bottom: 18px;
        }

        .music-song-info {
            min-width: 0;
            flex: 1 1 220px;
        }

        .track-meta-tag {
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: var(--sky-deep);
            font-weight: 700;
            margin-bottom: 4px;
        }

        .track-song-title {
            font-size: clamp(20px, 4.5vw, 23px);
            font-weight: normal;
            color: #243B4A;
            margin-bottom: 2px;
            overflow-wrap: anywhere;
        }

        .track-artist-name {
            font-size: 13.5px;
            color: var(--text-muted);
            overflow-wrap: anywhere;
        }

        .change-song-btn {
            min-height: 44px;
            padding: 10px 20px;
            border-radius: 24px;
            border: 1.5px solid #87CEEB;
            background: #F4FAFF;
            color: #2C5E7A;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s ease, background-color 0.2s ease, color 0.2s ease, border-color 0.2s ease;
        }

        .change-song-btn:hover {
            background: var(--sky-deep);
            color: #FFFFFF;
            border-color: var(--sky-deep);
            transform: translateY(-1px);
        }

        .song-settings-drawer {
            display: none;
            background: #FFFDF9;
            border: 1.5px dashed #9BD4F0;
            border-radius: 14px;
            padding: 18px;
            margin-bottom: 18px;
        }

        .song-settings-drawer.is-open {
            display: block;
            animation: bloomNoteReveal 0.35s cubic-bezier(0.22, 1, 0.36, 1) forwards;
        }

        .song-settings-title {
            font-size: 15px;
            font-weight: 700;
            color: #346F91;
            margin-bottom: 12px;
        }

        .yt-frame-wrapper {
            position: relative;
            width: 100%;
            aspect-ratio: 16 / 9;
            border-radius: 14px;
            overflow: hidden;
            background: #DCEFFC;
            border: 1px solid #CBE7F8;
        }

        .yt-frame-wrapper iframe {
            width: 100%;
            height: 100%;
            border: 0;
            display: block;
        }

        .music-footer-note {
            margin-top: 14px;
            font-size: 12.5px;
            color: var(--text-muted);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
        }

        .music-footer-note a {
            color: var(--sky-deep);
            text-decoration: none;
            font-weight: 600;
            min-height: 36px;
            display: inline-flex;
            align-items: center;
        }

        .music-footer-note a:hover {
            text-decoration: underline;
        }

        /* =========================================
           PHOTO VIEWING MODAL (MOBILE-SAFE)
        ========================================= */
        .modal {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(36, 59, 74, 0.6);
            backdrop-filter: blur(4px);
            z-index: 2000;
            justify-content: center;
            align-items: center;
            padding: 16px;
            overflow-y: auto;
        }

        .modal.show {
            display: flex;
        }

        .modal-box {
            background: #FFFDF9;
            max-width: 520px;
            width: 100%;
            max-height: 90dvh;
            overflow-y: auto;
            padding: 20px;
            border-radius: 20px;
            border: 2.5px solid #B8E0F6;
            text-align: center;
            box-shadow: 0 20px 45px rgba(24, 46, 62, 0.28);
            animation: bloomNoteReveal 0.38s cubic-bezier(0.22, 1, 0.36, 1) forwards;
        }

        .modal-box img {
            width: 100%;
            max-height: 46dvh;
            object-fit: contain;
            border-radius: 12px;
            margin-bottom: 14px;
            background: #EDF7FD;
        }

        .modal-box h3 {
            font-size: clamp(20px, 5vw, 24px);
            color: #3B7A9E;
            font-weight: normal;
            margin-bottom: 8px;
            overflow-wrap: anywhere;
        }

        .modal-box p {
            color: #5A7385;
            font-size: 14px;
            line-height: 1.7;
            margin-bottom: 18px;
            overflow-wrap: anywhere;
        }

        .close-modal {
            min-height: 44px;
            background: #87CEEB;
            color: #243B4A;
            border: none;
            padding: 10px 26px;
            border-radius: 22px;
            cursor: pointer;
            font-size: 13.5px;
            font-weight: 600;
            transition: background-color 0.2s ease, color 0.2s ease;
        }

        .close-modal:hover {
            background: var(--sky-deep);
            color: #FFFFFF;
        }

        footer {
            background: var(--bg-main);
            text-align: center;
            padding: 32px 16px;
            color: var(--text-muted);
            font-size: 13px;
            line-height: 1.9;
            border-top: 1px solid #CBE7F8;
        }

        /* =========================================
           RESPONSIVE BREAKPOINTS (320px TO 1024px+)
        ========================================= */
        @media (max-width: 1024px) {
            .memory-gallery {
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 20px;
            }
        }

        @media (max-width: 768px) {
            .hamburger-btn {
                display: flex;
            }

            .nav-links {
                display: none;
                width: 100%;
                flex-direction: column;
                align-items: stretch;
                gap: 4px;
                padding-top: 10px;
                margin-top: 6px;
                border-top: 1px solid rgba(135, 206, 235, 0.35);
            }

            .nav-links.is-open {
                display: flex;
                animation: bloomNoteReveal 0.28s ease forwards;
            }

            .nav-links a {
                padding: 12px 10px;
                min-height: 44px;
                border-radius: 10px;
            }

            .nav-links a:hover {
                background: var(--bg-soft);
                transform: none;
            }

            .envelope-grid {
                grid-template-columns: 1fr;
                gap: 16px;
            }

            .music-header-bar {
                flex-direction: column;
                align-items: stretch;
            }

            .change-song-btn {
                width: 100%;
                text-align: center;
            }

            .ambient-3d-node {
                opacity: calc(var(--f-opacity, 0.34) * 0.72);
            }
        }

        /* Large phones (431px - 600px): 2-column gallery */
        @media (max-width: 600px) {
            .memory-gallery {
                grid-template-columns: repeat(2, minmax(0, 1fr));
                gap: 14px;
            }

            .memory-card {
                padding: 10px 10px 14px;
                border-radius: 14px;
            }

            .memory-card h3 {
                font-size: 15.5px;
                margin: 10px 0 4px;
            }

            .memory-card p {
                font-size: 12.5px;
                line-height: 1.5;
            }

            .memory-view-pill {
                font-size: 10px;
                padding: 3px 8px;
            }

            .hero-actions .btn-primary,
            .hero-actions .btn-secondary {
                width: 100%;
                max-width: 340px;
            }
        }

        /* Standard & small mobile phones (<= 430px down to 320px) */
        @media (max-width: 430px) {
            header {
                padding: 12px 4.5%;
            }

            .hero {
                padding: 44px 14px;
                min-height: auto;
            }

            .appreciation,
            .memories,
            .music-section {
                padding: 60px 4.5%;
            }

            .music-player-card,
            .upload-drawer,
            .song-settings-drawer {
                padding: 16px;
                border-radius: 14px;
            }

            .drawer-actions .btn-primary,
            .drawer-actions .cancel-btn {
                width: 100%;
                justify-content: center;
            }

            .intro-bloom-stage {
                width: 260px;
                height: 190px;
            }

            .intro-center-flower {
                --f-size: 146px;
            }

            .intro-left-flower {
                --f-size: 88px;
            }

            .intro-right-flower {
                --f-size: 92px;
            }
        }

        @media (max-width: 350px) {
            .memory-gallery {
                grid-template-columns: 1fr;
                gap: 14px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            html {
                scroll-behavior: auto;
            }

            .ambient-3d-node,
            .intro-center-flower,
            .intro-left-flower,
            .intro-right-flower,
            .transition-flower-item,
            .transition-petal-burst {
                animation: none !important;
            }

            #intro-overlay,
            #section-flower-transition,
            .btn-primary,
            .btn-secondary,
            .envelope-card,
            .memory-card,
            .card-3d-badge,
            .music-player-card,
            .nav-links,
            .hamburger-line {
                transition: none !important;
            }
        }
    </style>
</head>

<body>

    <!-- Ambient Background Floating CSS 3D Flowers (Depth-Varied) -->
    <div class="ambient-flower-field" id="ambientFlowerField" aria-hidden="true"></div>

    <!-- JS-Controlled CSS 3D Flower Section Transition Container -->
    <div id="section-flower-transition" aria-hidden="true"></div>

    <!-- =========================================
         1. INTRO OVERLAY WITH CSS 3D FLOWERS
    ========================================= -->
    <div id="intro-overlay">
        <div class="intro-bloom-stage">
            <div class="flower-3d-object intro-left-flower" data-petals="6"></div>
            <div class="flower-3d-object intro-center-flower" data-petals="8"></div>
            <div class="flower-3d-object intro-right-flower" data-petals="7"></div>
            <span class="intro-label-pill">for <?php echo htmlspecialchars($friendName); ?></span>
        </div>

        <h2 class="intro-title">A little note is waiting for you...</h2>
        <p class="intro-sub">3D sky-blue blooms, cherished memories, and music</p>
        <button type="button" class="open-btn" onclick="openSpaceWithBloom()">Open Your Space</button>
    </div>

    <!-- =========================================
         NAVIGATION WITH MOBILE HAMBURGER MENU
    ========================================= -->
    <header>
        <nav class="navbar" aria-label="Primary Navigation">
            <a href="#home" class="logo" onclick="return transitionToSection(event, 'home')">
                <span class="flower-3d-object logo-flower-3d" data-petals="6" aria-hidden="true"></span>
                <span>little things.</span>
            </a>

            <button type="button"
                    class="hamburger-btn"
                    id="hamburgerBtn"
                    aria-label="Toggle navigation menu"
                    aria-expanded="false"
                    aria-controls="primaryNavLinks"
                    onclick="toggleMobileMenu()">
                <span class="hamburger-line"></span>
                <span class="hamburger-line"></span>
                <span class="hamburger-line"></span>
            </button>

            <ul class="nav-links" id="primaryNavLinks">
                <li><a href="#home" onclick="return transitionToSection(event, 'home')">Home</a></li>
                <li><a href="#letter" onclick="return transitionToSection(event, 'letter')">Notes</a></li>
                <li><a href="#memories" onclick="return transitionToSection(event, 'memories')">Memories</a></li>
                <li><a href="#music" onclick="return transitionToSection(event, 'music')">Music</a></li>
            </ul>
        </nav>
    </header>

    <?php if ($statusMessage !== ""): ?>
        <div class="status-banner <?php echo htmlspecialchars($statusType); ?>">
            <?php echo htmlspecialchars($statusMessage); ?>
        </div>
    <?php endif; ?>

    <!-- =========================================
         HERO SECTION
    ========================================= -->
    <section class="hero" id="home">
        <p class="subtitle">A LITTLE SOMETHING FOR YOU</p>

        <h1>
            Hello, <span><?php echo htmlspecialchars($friendName); ?></span>.
        </h1>

        <p class="hero-text">
            In a fast-moving world, some people bring a calm, sky-blue kind of peace wherever they go.
            This little corner of the internet was made to celebrate you and the moments we share.
        </p>

        <div class="hero-actions">
            <button type="button" class="btn-primary" onclick="spawnClickPetals(6); transitionToSection(null, 'memories')">
                Explore Memories
            </button>
            <button type="button" class="btn-secondary" onclick="spawnClickPetals(5); transitionToSection(null, 'music')">
                Open Music Player
            </button>
            <button type="button" class="btn-secondary" onclick="shower3DFlowerPetals()">
                <span class="flower-3d-object btn-flower-mini" data-petals="6" aria-hidden="true"></span>
                <span>Send 3D Petals (<span id="petal-count">0</span>)</span>
            </button>
        </div>

        <p class="small-note">
            Made with genuine appreciation
        </p>
    </section>

    <!-- =========================================
         INTERACTIVE NOTES (BLOOMING REVEAL)
    ========================================= -->
    <section class="appreciation" id="letter">
        <p class="subtitle">INTERACTIVE NOTES</p>
        <h2>Open a note...</h2>
        <p>
            Tap each card below whenever you need a quick reminder.
        </p>

        <div class="envelope-grid">
            <div class="envelope-card" onclick="toggleNoteBloom(this)">
                <div class="card-3d-badge">
                    <div class="flower-3d-object" data-petals="8"></div>
                </div>
                <h3>Open when you need a smile</h3>
                <p class="envelope-hint">Tap to bloom note</p>
                <div class="envelope-content">
                    Just a reminder that your laugh and energy make ordinary days ten times brighter. Never stop being the awesome person you are.
                </div>
            </div>

            <div class="envelope-card" onclick="toggleNoteBloom(this)">
                <div class="card-3d-badge">
                    <div class="flower-3d-object" data-petals="6"></div>
                </div>
                <h3>Open after a long day</h3>
                <p class="envelope-hint">Tap to bloom note</p>
                <div class="envelope-content">
                    Take a deep breath. You are doing better than you think, and I am always rooting for your wins, big or small. Rest well tonight.
                </div>
            </div>

            <div class="envelope-card" onclick="toggleNoteBloom(this)">
                <div class="card-3d-badge">
                    <div class="flower-3d-object" data-petals="7"></div>
                </div>
                <h3>Open just because</h3>
                <p class="envelope-hint">Tap to bloom note</p>
                <div class="envelope-content">
                    Thank you for the random talks, the genuine kindness, and for simply being part of my story. I am really grateful to have a friend like you.
                </div>
            </div>
        </div>
    </section>

    <!-- =========================================
         MEMORIES GALLERY & TOGGLE UPLOAD FORM
    ========================================= -->
    <section class="memories" id="memories">
        <p class="subtitle">KEEPSAKE GALLERY</p>
        <h2>Some things worth remembering.</h2>
        <p class="section-description">
            Click any memory card to view the photo in full size.
        </p>

        <div class="memory-controls-bar">
            <button type="button"
                    class="toggle-memory-btn"
                    id="toggleMemoryFormBtn"
                    aria-expanded="false"
                    aria-controls="memoryUploadDrawer"
                    onclick="toggleMemoryUploadForm()">
                <span id="toggleMemoryBtnLabel">+ Add New Memory</span>
            </button>

            <!-- Hidden by default on load; resets to hidden after successful upload -->
            <div class="upload-drawer" id="memoryUploadDrawer" aria-hidden="true">
                <h3>Add a New Memory</h3>
                <p class="drawer-sub">Upload a photo (JPG, PNG, WEBP, or GIF up to 5 MB) to save it to the gallery.</p>

                <form method="POST" enctype="multipart/form-data" id="memoryUploadForm" onsubmit="handleSingleSubmit(this)">
                    <input type="hidden" name="action" value="upload_memory">

                    <div class="form-field">
                        <label for="memory_photo">Photo Upload</label>
                        <input type="file" id="memory_photo" name="memory_photo" accept=".jpg,.jpeg,.png,.webp,.gif" required>
                    </div>

                    <div class="form-field">
                        <label for="memory_title">Memory Title</label>
                        <input type="text" id="memory_title" name="memory_title" maxlength="180" placeholder="e.g. Afternoon Walk" required>
                    </div>

                    <div class="form-field">
                        <label for="memory_description">Description</label>
                        <textarea id="memory_description" name="memory_description" placeholder="Write a short description for this memory..."></textarea>
                    </div>

                    <div class="drawer-actions">
                        <button type="submit" class="btn-primary" id="uploadMemorySubmitBtn">Upload</button>
                        <button type="button" class="cancel-btn" onclick="hideMemoryUploadForm()">Cancel</button>
                    </div>
                </form>
            </div>
        </div>

        <div class="memory-gallery">
            <?php if (empty($memories)): ?>
                <p class="section-description" style="grid-column: 1 / -1;">
                    No memories saved yet.
                </p>
            <?php else: ?>
                <?php foreach ($memories as $idx => $mem): ?>
                    <?php
                    $fallbackNum = ($idx % 3) + 1;
                    $fallbackImg = "https://placehold.co/800x600/DCEFFC/4A90B8?text=Memory+" . $fallbackNum;
                    $imgAttr = htmlspecialchars($mem['image_path'], ENT_QUOTES, 'UTF-8');
                    $fbAttr = htmlspecialchars($fallbackImg, ENT_QUOTES, 'UTF-8');
                    ?>
                    <article class="memory-card"
                             data-img="<?php echo $imgAttr; ?>"
                             data-fallback="<?php echo $fbAttr; ?>"
                             data-title="<?php echo htmlspecialchars($mem['title'], ENT_QUOTES, 'UTF-8'); ?>"
                             data-desc="<?php echo htmlspecialchars($mem['description'], ENT_QUOTES, 'UTF-8'); ?>"
                             onclick="openMemoryModal(this)">
                        <div class="memory-media-wrap">
                            <img src="<?php echo $imgAttr; ?>"
                                 alt="<?php echo htmlspecialchars($mem['title'], ENT_QUOTES, 'UTF-8'); ?>"
                                 width="800"
                                 height="600"
                                 loading="lazy"
                                 decoding="async"
                                 onerror="this.onerror=null;this.src='<?php echo $fbAttr; ?>';">
                            <span class="memory-view-pill">View Photo</span>
                        </div>
                        <h3><?php echo htmlspecialchars($mem['title']); ?></h3>
                        <p><?php echo htmlspecialchars($mem['description']); ?></p>
                    </article>
                <?php endforeach; ?>
            <?php endif; ?>
        </div>
    </section>

    <!-- =========================================
         COMPACT YOUTUBE MUSIC PLAYER (CHANGE SONG ANYTIME)
    ========================================= -->
    <section class="music-section" id="music">
        <p class="subtitle">FEATURED SONG</p>
        <h2>Music Player</h2>
        <p class="section-description">
            Play the current song whenever you choose, or update the featured YouTube video anytime.
        </p>

        <div class="music-player-card">
            <div class="music-header-bar">
                <div class="music-song-info">
                    <p class="track-meta-tag">Now Featured</p>
                    <h3 class="track-song-title" id="displayedSongTitle"><?php echo htmlspecialchars($currentSong["title"]); ?></h3>
                    <p class="track-artist-name" id="displayedArtistName"><?php echo htmlspecialchars($currentSong["artist"]); ?></p>
                </div>

                <button type="button"
                        class="change-song-btn"
                        id="changeSongToggleBtn"
                        aria-expanded="false"
                        aria-controls="songSettingsDrawer"
                        onclick="toggleSongSettingsForm()">
                    Change Song
                </button>
            </div>

            <!-- Hidden by default; reveals song settings form when clicked -->
            <div class="song-settings-drawer" id="songSettingsDrawer" aria-hidden="true">
                <div class="song-settings-title">Update Featured YouTube Song</div>

                <form method="POST" id="songSettingsForm" onsubmit="handleSingleSubmit(this)">
                    <input type="hidden" name="action" value="update_song">

                    <div class="form-field">
                        <label for="song_title">Song Title</label>
                        <input type="text"
                               id="song_title"
                               name="song_title"
                               maxlength="180"
                               value="<?php echo htmlspecialchars($currentSong["title"]); ?>"
                               required>
                    </div>

                    <div class="form-field">
                        <label for="artist_name">Artist Name</label>
                        <input type="text"
                               id="artist_name"
                               name="artist_name"
                               maxlength="180"
                               value="<?php echo htmlspecialchars($currentSong["artist"]); ?>"
                               required>
                    </div>

                    <div class="form-field">
                        <label for="youtube_url">YouTube Video URL</label>
                        <input type="url"
                               id="youtube_url"
                               name="youtube_url"
                               maxlength="500"
                               value="<?php echo htmlspecialchars($currentSong["youtube_url"]); ?>"
                               placeholder="https://www.youtube.com/watch?v=..."
                               required>
                    </div>

                    <div class="drawer-actions">
                        <button type="submit" class="btn-primary" id="saveSongSubmitBtn">Save Changes</button>
                        <button type="button" class="cancel-btn" onclick="hideSongSettingsForm()">Cancel</button>
                    </div>
                </form>
            </div>

            <div class="yt-frame-wrapper">
                <iframe
                    id="youtubePlayerFrame"
                    src="https://www.youtube.com/embed/<?php echo htmlspecialchars($currentSong["youtube_id"]); ?>?rel=0&modestbranding=1"
                    title="<?php echo htmlspecialchars($currentSong["title"] . " - " . $currentSong["artist"]); ?>"
                    loading="lazy"
                    allow="accelerometer; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                    allowfullscreen>
                </iframe>
            </div>

            <div class="music-footer-note">
                <span><strong><?php echo htmlspecialchars($currentSong["title"]); ?></strong> &mdash; <?php echo htmlspecialchars($currentSong["artist"]); ?></span>
                <a id="externalYouTubeLink"
                   href="<?php echo htmlspecialchars($currentSong["youtube_url"]); ?>"
                   target="_blank"
                   rel="noopener noreferrer">
                    Open on YouTube
                </a>
            </div>
        </div>
    </section>

    <!-- =========================================
         PHOTO VIEWING MODAL
    ========================================= -->
    <div class="modal" id="photoModal" role="dialog" aria-modal="true" aria-labelledby="modalPhotoTitle" onclick="handleModalBackdrop(event)">
        <div class="modal-box">
            <img id="modalPhotoImg" src="" alt="Memory photo preview">
            <h3 id="modalPhotoTitle">Memory Title</h3>
            <p id="modalPhotoDesc">Memory description</p>
            <button type="button" class="close-modal" onclick="closePhotoModal()">Close</button>
        </div>
    </div>

    <!-- =========================================
         FOOTER
    ========================================= -->
    <footer>
        <p>Made especially for <strong><?php echo htmlspecialchars($friendName); ?></strong></p>
        <p>2026 | A little space of appreciation.</p>
    </footer>

    <!-- =========================================
         JAVASCRIPT: 3D FLOWERS, MENU, TOGGLES & MODAL
    ========================================= -->
    <script>
        let petalClickCount = 0;
        let sectionTransitionTimer = null;

        const prefersReducedMotion = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;

        // Clean redirect notice query from URL bar after page load
        (function cleanNoticeParam() {
            if (window.location.search.indexOf("notice=") !== -1) {
                const url = new URL(window.location.href);
                url.searchParams.delete("notice");
                window.history.replaceState({}, document.title, url.pathname + url.search + url.hash);
            }
        })();

        // Prevent duplicate accidental form submissions
        function handleSingleSubmit(formEl) {
            if (!formEl) return;
            if (formEl.dataset.submitting === "true") {
                return false;
            }
            formEl.dataset.submitting = "true";
            const submitButtons = formEl.querySelectorAll('button[type="submit"]');
            for (let i = 0; i < submitButtons.length; i++) {
                submitButtons[i].disabled = true;
            }
            spawnClickPetals(5);
            return true;
        }

        // Build individual CSS 3D petals for any .flower-3d-object element
        function build3DFlowerElement(petals = 8, sizePx = null) {
            const count = Math.max(5, Math.min(12, parseInt(petals, 10) || 8));
            const flower = document.createElement("div");
            flower.className = "flower-3d-object";
            flower.style.setProperty("--petal-total", String(count));
            if (sizePx) {
                flower.style.setProperty("--f-size", sizePx + "px");
            }

            const assembly = document.createElement("div");
            assembly.className = "flower-3d-assembly";

            for (let i = 0; i < count; i++) {
                const pivot = document.createElement("div");
                pivot.className = "flower-petal-pivot";
                pivot.style.setProperty("--idx", String(i));

                const blade = document.createElement("div");
                blade.className = "flower-petal-blade";

                pivot.appendChild(blade);
                assembly.appendChild(pivot);
            }

            const center = document.createElement("div");
            center.className = "flower-center-disk";
            assembly.appendChild(center);

            flower.appendChild(assembly);
            return flower;
        }

        function hydrateStatic3DFlowers(root = document) {
            const targets = root.querySelectorAll(".flower-3d-object");
            for (let t = 0; t < targets.length; t++) {
                const el = targets[t];
                if (el.dataset.built === "true") continue;
                const count = parseInt(el.dataset.petals || "8", 10);
                el.style.setProperty("--petal-total", String(count));

                const assembly = document.createElement("div");
                assembly.className = "flower-3d-assembly";

                for (let i = 0; i < count; i++) {
                    const pivot = document.createElement("div");
                    pivot.className = "flower-petal-pivot";
                    pivot.style.setProperty("--idx", String(i));

                    const blade = document.createElement("div");
                    blade.className = "flower-petal-blade";

                    pivot.appendChild(blade);
                    assembly.appendChild(pivot);
                }

                const center = document.createElement("div");
                center.className = "flower-center-disk";
                assembly.appendChild(center);

                el.appendChild(assembly);
                el.dataset.built = "true";
            }
        }

        function initAmbient3DFlowerField() {
            const field = document.getElementById("ambientFlowerField");
            if (!field) return;

            const placements = [
                { top: "14%", left: "2%", size: 102, petals: 8, dur: "22s", delay: "0s", depth: "1.08", opacity: "0.36" },
                { top: "34%", right: "2%", size: 88, petals: 6, dur: "25s", delay: "-4s", depth: "0.84", opacity: "0.26" },
                { top: "62%", left: "2%", size: 92, petals: 7, dur: "23s", delay: "-7s", depth: "0.88", opacity: "0.28" },
                { top: "78%", right: "2%", size: 108, petals: 8, dur: "26s", delay: "-2s", depth: "1.12", opacity: "0.38" }
            ];

            const frag = document.createDocumentFragment();
            for (let i = 0; i < placements.length; i++) {
                const item = placements[i];
                const node = document.createElement("div");
                node.className = "ambient-3d-node";
                node.style.top = item.top;
                if (item.left) node.style.left = item.left;
                if (item.right) node.style.right = item.right;
                node.style.setProperty("--float-dur", item.dur);
                node.style.setProperty("--float-delay", item.delay);
                node.style.setProperty("--f-depth", item.depth);
                node.style.setProperty("--f-opacity", item.opacity);

                node.appendChild(build3DFlowerElement(item.petals, item.size));
                frag.appendChild(node);
            }
            field.appendChild(frag);
        }

        // JS-controlled CSS 3D flower bloom transition between sections (~25% larger)
        function playSectionFlowerTransition() {
            if (prefersReducedMotion) return;

            const stage = document.getElementById("section-flower-transition");
            if (!stage) return;

            stage.innerHTML = "";
            stage.classList.add("is-running");

            const coords = [
                { x: "50%", y: "50%", size: 215, petals: 8, dur: "1.05s", delay: "0ms", depth: "1.1" },
                { x: "22%", y: "30%", size: 145, petals: 6, dur: "0.95s", delay: "45ms", depth: "0.85" },
                { x: "78%", y: "32%", size: 152, petals: 7, dur: "0.98s", delay: "75ms", depth: "1.12" },
                { x: "28%", y: "72%", size: 138, petals: 6, dur: "0.94s", delay: "95ms", depth: "0.82" },
                { x: "74%", y: "70%", size: 150, petals: 8, dur: "1.0s", delay: "65ms", depth: "1.06" }
            ];

            const frag = document.createDocumentFragment();
            for (let i = 0; i < coords.length; i++) {
                const pt = coords[i];
                const wrapper = document.createElement("div");
                wrapper.className = "transition-flower-item";
                wrapper.style.left = pt.x;
                wrapper.style.top = pt.y;
                wrapper.style.setProperty("--t-dur", pt.dur);
                wrapper.style.setProperty("--t-depth", pt.depth);
                wrapper.style.animationDelay = pt.delay;

                wrapper.appendChild(build3DFlowerElement(pt.petals, pt.size));
                frag.appendChild(wrapper);
            }
            stage.appendChild(frag);

            clearTimeout(sectionTransitionTimer);
            sectionTransitionTimer = setTimeout(() => {
                stage.classList.remove("is-running");
                stage.innerHTML = "";
            }, 1150);
        }

        // Mobile navigation menu controls
        function setMobileMenuState(open) {
            const btn = document.getElementById("hamburgerBtn");
            const links = document.getElementById("primaryNavLinks");
            if (!btn || !links) return;
            btn.classList.toggle("is-open", open);
            btn.setAttribute("aria-expanded", open ? "true" : "false");
            links.classList.toggle("is-open", open);
        }

        function toggleMobileMenu() {
            const links = document.getElementById("primaryNavLinks");
            if (!links) return;
            setMobileMenuState(!links.classList.contains("is-open"));
        }

        function transitionToSection(event, sectionId) {
            if (event) {
                event.preventDefault();
            }
            setMobileMenuState(false);

            const target = document.getElementById(sectionId);
            if (!target) return false;

            playSectionFlowerTransition();
            target.scrollIntoView({ behavior: prefersReducedMotion ? "auto" : "smooth" });
            return false;
        }

        function openSpaceWithBloom() {
            const overlay = document.getElementById("intro-overlay");
            if (overlay) {
                overlay.classList.add("opened");
            }
            playSectionFlowerTransition();
            spawnClickPetals(7);
        }

        function toggleNoteBloom(card) {
            card.classList.toggle("active");
            if (card.classList.contains("active")) {
                spawnClickPetals(4);
            }
        }

        function shower3DFlowerPetals() {
            petalClickCount++;
            const counter = document.getElementById("petal-count");
            if (counter) {
                counter.textContent = String(petalClickCount);
            }
            spawnClickPetals(9);
        }

        function spawnClickPetals(count = 6) {
            if (prefersReducedMotion) return;
            const safeCount = Math.min(count, 10);

            for (let i = 0; i < safeCount; i++) {
                setTimeout(() => {
                    const petal = document.createElement("div");
                    petal.className = "transition-petal-burst";
                    const w = Math.floor(Math.random() * 9) + 16;
                    const h = Math.round(w * 1.48);
                    const dx = (Math.random() > 0.5 ? 1 : -1) * (Math.floor(Math.random() * 34) + 12);
                    const dur = (Math.random() * 1.0 + 1.85).toFixed(2) + "s";

                    petal.style.left = (Math.random() * 86 + 7) + "vw";
                    petal.style.top = (Math.random() * 52 + 24) + "vh";
                    petal.style.setProperty("--tp-w", w + "px");
                    petal.style.setProperty("--tp-h", h + "px");
                    petal.style.setProperty("--tp-dx", dx + "px");
                    petal.style.setProperty("--tp-dur", dur);

                    document.body.appendChild(petal);
                    setTimeout(() => {
                        petal.remove();
                    }, 3000);
                }, i * 55);
            }
        }

        // =========================================
        // MEMORIES UPLOAD FORM TOGGLE
        // =========================================
        function showMemoryUploadForm() {
            const drawer = document.getElementById("memoryUploadDrawer");
            const btn = document.getElementById("toggleMemoryFormBtn");
            const label = document.getElementById("toggleMemoryBtnLabel");
            if (drawer) {
                drawer.classList.add("is-open");
                drawer.setAttribute("aria-hidden", "false");
            }
            if (btn) {
                btn.classList.add("is-expanded");
                btn.setAttribute("aria-expanded", "true");
            }
            if (label) {
                label.textContent = "Hide Upload Form";
            }
            spawnClickPetals(4);
        }

        function hideMemoryUploadForm() {
            const drawer = document.getElementById("memoryUploadDrawer");
            const btn = document.getElementById("toggleMemoryFormBtn");
            const label = document.getElementById("toggleMemoryBtnLabel");
            const form = document.getElementById("memoryUploadForm");

            if (drawer) {
                drawer.classList.remove("is-open");
                drawer.setAttribute("aria-hidden", "true");
            }
            if (form) {
                form.reset();
                form.dataset.submitting = "false";
                const subBtns = form.querySelectorAll('button[type="submit"]');
                for (let i = 0; i < subBtns.length; i++) {
                    subBtns[i].disabled = false;
                }
            }
            if (btn) {
                btn.classList.remove("is-expanded");
                btn.setAttribute("aria-expanded", "false");
            }
            if (label) {
                label.textContent = "+ Add New Memory";
            }
        }

        function toggleMemoryUploadForm() {
            const drawer = document.getElementById("memoryUploadDrawer");
            if (!drawer) return;
            if (drawer.classList.contains("is-open")) {
                hideMemoryUploadForm();
            } else {
                showMemoryUploadForm();
            }
        }

        // =========================================
        // SONG SETTINGS FORM TOGGLE
        // =========================================
        function toggleSongSettingsForm() {
            const drawer = document.getElementById("songSettingsDrawer");
            const btn = document.getElementById("changeSongToggleBtn");
            if (!drawer) return;

            if (drawer.classList.contains("is-open")) {
                hideSongSettingsForm();
            } else {
                drawer.classList.add("is-open");
                drawer.setAttribute("aria-hidden", "false");
                if (btn) {
                    btn.setAttribute("aria-expanded", "true");
                }
                spawnClickPetals(4);
            }
        }

        function hideSongSettingsForm() {
            const drawer = document.getElementById("songSettingsDrawer");
            const btn = document.getElementById("changeSongToggleBtn");
            const form = document.getElementById("songSettingsForm");

            if (drawer) {
                drawer.classList.remove("is-open");
                drawer.setAttribute("aria-hidden", "true");
            }
            if (form) {
                form.dataset.submitting = "false";
                const subBtns = form.querySelectorAll('button[type="submit"]');
                for (let i = 0; i < subBtns.length; i++) {
                    subBtns[i].disabled = false;
                }
            }
            if (btn) {
                btn.setAttribute("aria-expanded", "false");
            }
        }

        // =========================================
        // MEMORY PHOTO MODAL
        // =========================================
        function openMemoryModal(cardEl) {
            const modal = document.getElementById("photoModal");
            const imgEl = document.getElementById("modalPhotoImg");
            const primarySrc = cardEl.getAttribute("data-img");
            const fallbackSrc = cardEl.getAttribute("data-fallback");

            imgEl.onerror = function () {
                imgEl.onerror = null;
                imgEl.src = fallbackSrc;
            };
            imgEl.src = primarySrc;

            document.getElementById("modalPhotoTitle").textContent = cardEl.getAttribute("data-title");
            document.getElementById("modalPhotoDesc").textContent = cardEl.getAttribute("data-desc");
            modal.classList.add("show");
            spawnClickPetals(4);
        }

        function handleModalBackdrop(event) {
            if (event.target && event.target.id === "photoModal") {
                closePhotoModal();
            }
        }

        function closePhotoModal() {
            const modal = document.getElementById("photoModal");
            if (modal) {
                modal.classList.remove("show");
            }
        }

        document.addEventListener("keydown", function (e) {
            if (e.key === "Escape") {
                closePhotoModal();
                setMobileMenuState(false);
            }
        });

        hydrateStatic3DFlowers(document);
        initAmbient3DFlowerField();
    </script>

</body>
</html>