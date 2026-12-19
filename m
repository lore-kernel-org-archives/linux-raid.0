Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651254;
	b=h/KiU8FpSgSeWZHKzd8SGWArRFr8/Bs+wNte4YHSGlDmRKXrFSFZcemaW/AFfH9NfiY7
	 CKq5mtrCCBjtnRSA6SpLJAAGfuRiTUwkrEhVcbV70aS9lmzSpUitN9Q/QQnIcvJW3NOcR
	 wPzu1VoyA172cJiWKnnNHKvUSgNn/C2zseNz0dlYeVcY0zahMFoXWZKoH5rVO/ibeoQIR
	 3YWIbzIhwyS302DkJSEkZQp6JC6DJEntC/ur75/KV9666MDrnnk/AFpbiiWHxHLBzLPet
	 WZJOFw8itc7lsPrS9rLzJFjtyG++vM2Ufxk1JlmoNxC2C833usnXBBP/p/j+skfhLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i11ulVLwcDZfimJYOUs+EHRiwR1ONNNLJ5EBljEkDHc=;
	b=Y2JSaxl8StCLgAQSj0lkJDbMH9C4mHAGoKgHGQ0STRIxXrlvNrcIjeChZmhoqBOZ9zwh
	 gp6vZQVTWBf3/kmxnOKVMqUQgP74POefWZCkJpLWMJ2gfzzczg31Tb3zI6u+cDQWGx8uh
	 iY2QtOtfyAs2GLx1f7ZPBIL5TmNYwr4yJZZ1sKG18PP2q/Ok03h6mUMpziHnZYqIJrB7v
	 UGgQ9iAh3u4Kd7seZNbNyiSvA7wCK9U0mLDDNbj/0eaBb+nP7OtaLbxD84QN3s6p9M3Rt
	 Y07Kxy7iCNkkuT0AU+h1otcGAxWtT+PqkF+e/49sdaQFppNpr7XI2eTS8JqDqXBJAMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5iVbbsA;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCE4606A32D
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 03:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5iVbbsA
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso1390265a91.2
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 19:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651253; x=1798256053; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i11ulVLwcDZfimJYOUs+EHRiwR1ONNNLJ5EBljEkDHc=;
        b=o5iVbbsAnjnX9W6al3IAeRQnIwXy8wPXMQ4i8UcW7f3h4YNIRbEYZgw+QYoKvPEpS4
         9Cm/ciSIfwhXG0fOfkwyWpVy4wZWoKl6XtUfzOLBBtB6U6HvxwB/TX+61k3uOiKzDJpP
         omyHVeGX0CUdd1oi1zy9QLxCW203Mfc3Luk8GTZYkU4cdXKGOrX8OXOPFDrV2nhuNfRT
         Jv7chQS8uboWDNT0zAXK6HdhCgh2kmbCxhhkmBmZEchsYeIdN4QEr5E7/va4C2vcYnnT
         Jxq9aO87MLhAfBEaGF20LDv+zpgOBorl/TlFYjFBcyv/Chc5pd7HYK1MVyElKj5r5eUZ
         r6qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651253; x=1798256053;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i11ulVLwcDZfimJYOUs+EHRiwR1ONNNLJ5EBljEkDHc=;
        b=ECXlU2d9y7YbfADKuVy5Q1sAmq8JZF/wlZo/rwHly5NeY++ZSyF5tpNYtcm6oo0oiI
         GRJLPqF1iMZ0neKO4/cd1BSrNCJlMWhgHyotYuRB04jrn9JymII6DSW+17Z2ZaBS2dN5
         9sG1sEn8pzIbPdxVUqIaI60HWCUrdnS/PEgevHzhn9LzizvD0dVtUrYnvkGW39R4a1Na
         KOSlFNhLEG7KxILp9DhSHTQkQ0/AIDDBZxZwbupsF9srvfa9dbrtXH7EwdatGcQG2yB4
         IUn66meHUyjrk2laaseTEfqO99tWv4gE6w4UpSHkb9BxZygM24acMoCDpsAcBtdJviPM
         1x2w==
X-Gm-Message-State: AB4q+uHGvVM5rppCy+jN/+uaXYEbJkqMsExT34m+flcq+3oP8KoNjSfe
	MigBGUaB4fGjCa3lwBs5SHnk8NuLjhijRMXfOWFC6mQ9e5wN2FdGRxDIppcnuWrk4w8=
X-Gm-Gg: AZFdTZfLpVsD/FEYNi/KUzn690vlX84qzbuRAGkitmj1KpNqAk2/AbQhEX1SxQCHDFo
	y25wp9LIWkAyYz+b63C33a8jUhLGWwAaAABBgZtS66s/gdYQ4aILuTLIpoPhYiqGBWNokEKTHME
	HiKQnxHD7nOx2xciPeH7xPLhsh5IN/N9eH3QRJF2hRKrLVD105JXu3ZrXAMtr4tzxvlwJ52nx8e
	FbWVkp75mdevZ3SLrV3gFfqu8jjwf3g/wCkfn2+Ks/TSAn6HfFxEP+wi7Yr/FKLP7/f2X4SVLWy
	RFG0DvL5c3H7vSxbarCxKUpM6/L2XzOorNI1O2UH8bW3cpciXik5OT00A/G1VVO6AfvCQzPrrHD
	lF0Kn6XXhRSCdYq5W2EaoE6XqCRA49ftXdzBIqJT8sJ/vurgBBc7KAy0nwBBOXc1uSj63Jxowsh
	0t3OogN+7EenrMH81KfzJF2XHuiubqDEl//4cAhKVsmwF0ckvTmFjESSQ3Xlv3AKm/uOxYwnOXY
	u5EOmj/m4X2EWXXlqQgprGRTJuuTCQxAUIs1zYNQi4HkDUnXZz2pWWJsxyRP0ti9KTzntex7Tga
	2wmxa6Qy8t/z9jF9bxEjKhYLgHhXCy5mk1YkeQHXW2V9IM45xD/MZQ4nPyk/U7c7+YaqaK9hXrM
	7NVrW6OufjXBn5u9gXeovbxBK9f26weKWa+9UCpsfDm3YPv9o+ZshDts3x6aRAL9zD/WNVCSdUz
	nBzCZJfTX9o7Pam4CEz0dasxGJK5KM
X-Received: by 2002:a17:90b:1350:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b9b3ad7da9mr530013a91.29.1797651252574;
        Fri, 18 Dec 2026 19:34:12 -0800 (PST)
Received: from [10.1.1.107] ([20.57.133.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b087401bsm778284a91.8.2026.12.18.19.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:34:12 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v3 4/4] md/raid0: validate device count before allocating devlist
Date: Sat, 19 Dec 2026 03:34:11 +0000
Message-ID: <20261219-raid0-v3-4@ylh440104.gmail.com>
In-Reply-To: <20261219-raid0-cover-v3@ylh440104.gmail.com>
References: <20261219-raid0-cover-v3@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>,
 Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: Chandradhar Kumar <chandradhar.2003@gmail.com>

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks. Move the
existing device count validation before allocation to reject invalid
configurations before attempting a potentially excessive allocation.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Chandradhar Kumar <chandradhar.2003@gmail.com>
Link: https://patch.msgid.link/20260907132936.6677-1-chandradhar.2003@gmail.c=
om
Signed-off-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index cdfc7e8..6ee2e00 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -75,7 +75,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
r0conf **private_conf)
 	*private_conf =3D ERR_PTR(-ENOMEM);
 	if (!conf)
 		return -ENOMEM;
+
+	cnt =3D 0;
 	rdev_for_each(rdev1, mddev) {
+		cnt++;
 		pr_debug("md/raid0:%s: looking at %pg\n",
 			 mdname(mddev),
 			 rdev1->bdev);
@@ -138,6 +141,13 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 		goto abort;
 	}
=20
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
 	err =3D -ENOMEM;
 	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
@@ -197,11 +207,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 			smallest =3D rdev1;
 		cnt++;
 	}
-	if (cnt !=3D mddev->raid_disks) {
-		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
-			mdname(mddev), cnt, mddev->raid_disks);
-		goto abort;
-	}
 	zone->nb_dev =3D cnt;
 	zone->zone_end =3D smallest->sectors * cnt;
=20
--=20
2.43.0

