Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291168;
	b=SMJ2JtPGM0early+rnp+J6yQYjlxp5+e9dmKP9mr/tFHAmHD+9cmJJIqf+HFOvna0m1c
	 aNPjb7l9z4r4hcRFRCayLjSCF0CIjThKpV9k+fntqOwi7NannqQZiyRKTfVKDr5lSKvNY
	 2QLgmAXGhInhRck7wjeWynvNk6bzMGG9uei3fcxx6hZOhx/QGn8xFpRKJ2H4oGJ2J7Dil
	 UY+gXs3UZcM/J8wG1jD6MaxG5BICbiTLfCgrtYdf7mHgjek+0QADDRVCbbQj4/Rp0C2rv
	 HIgFDBn7DivjBis2FEgnpQrydccZG7DF00AfnmvzublBW8RWkTRVCxEsP1MQ/E5adSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
	b=OwfRY0FcRGs17FfSsFPeHwsDhejEp9IDpOXXybL2qOjFzT1zitrzeLuD9iRyL45OCZom
	 k++5l/MTBiKYFSlZRr0sZsw4xfdzDS5cu89VuFImUG2kPFesj3ff1DXnijjjgb2J4vsdf
	 TlDvuO0jojHyAnhjMTASxxkPsBjrOfD8A/FP4QpeBChDwJMRuAZz3v010WTJfRJ9elRTM
	 y7ofE3lx9tVuLaDyVFYEQSL3BW/qwl7DVRUlwI0ahEj8T1rwg2iGFfjie2FOorBNe5BGv
	 b+5EYmPBdqIambhLz0taQGL96HhC0JvW+ZTFPMGvccfJSBdxPcG9werKb5xqPzgCsog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZqYeRo/Z";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0259B606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 23:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0259B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqYeRo/Z
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so85914b3a.1
        for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 15:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291167; x=1797895967; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=ZqYeRo/Z7Mk2hbMUjzppXoKn8TsnBegAjVr69TsFuIYgMlsMaB/GR1Sh25Y25UlIkk
         Nf2Q7XngfZvES7UOknamiDTT92/7a21xleY5mqHq9VeD6NLJJB9ulHf1dNGVjtyHj8Hi
         iGx9qrEGQye+550Ay5Rw7Ok5vVfKvmtaUszTvuLKamGNRc2kSsrPHhOzcAT0jRZZWqGv
         9FOl+DhnoJq73/XnnnJ9Ktrnj6PiVLBRYSdbNTTNyg47KXdWKGyph99nR72aawqq0SJd
         G7Jk42MMDjIY5yCLp6xptQ+zS21chKQWHPh/HSO9s5TVahqQmZVogX/47pjm8ce9PhLR
         94tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291167; x=1797895967;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=kn5oYn3rQKWbxapuCYZZM5pC2Drd5qTlum3kc3UJex4V4fsO6Y2lq4sWMuggk3mT6j
         +BAwT/f7HiRJx3Mpcd7scY3gu5A+tH7j8bzThcZZlWQmSmDboY9Fi/hk2vd/FZRQFm5O
         LBC7Tjah9g9K0vmXDmG8luVjKjooZ5kfKbL7HaG5B9ONaJ6Mpsb2wlJON3TJg9+Gy/RX
         2Djuz5eih3c6tufRp396b4hUhgAuHK4Vi3WDVW2vxxvRUvl85x6m5TKGmIrR8DBV7XYD
         FbC/WjescOgXW1ETxqPvgay9ooXWnX6kUMRxhG/0S/PH0bMwnxE6V6q1+B0j4PSUVEp5
         J+IA==
X-Gm-Message-State: AB4q+uGy2Ox0B2Lxti+Wt2eSK8fPAHMC/GJhz6VpCOUhDEwvY6tQD7Qn
	SXkfcr80I1Cjp1Pf6/rJb9WleCeBw0LCnV4E/xrj964uDlHr5elpBeAM
X-Gm-Gg: AZFdTZcsNxw5DbQVdYlGDdHvKXJPiuxzoHtbT4sN8jBF38iDgcoWtY2ZGeW4pFWwW/d
	T6bD8TJFDLU98UnseIfb6JzqPKi38i5BDVWknN/tohjrMTV9qcs1QaM+zzpgS988++Tuz0BVY2l
	o/i+vxf+7h5IWvg7CeFnt3iAJbqZLLTwrGs9B1X/CKgQIcYfLj0yHzmXO1tnrkNYjcpqeOezqG2
	wIX5gbagZ4zKnMIOLbSOtQ+zdXR08xmy7C/0Zl4HaLNfW5ZnUbYZmA2j4Lir+l4N0dKk4059pr2
	Mrum4cS25itz+QVRMpfZf6gi1sPeOR1Q7/OUjZzWW+k9XqyKdnoCFzO5k0JtVh5FRiXxwiCjZtJ
	RPT/z/rLsQq11CsYmBv7QltDMXNMRNsqoFpbJ2JZXYws02q+H0iXbboTBeuZ9gzQc3OkT9zBV6h
	Y9FVLDPY4FGw6Z3T6euzZCl30E9fowCVoWAkGcrF8zXyc2CGWO3ZJh1+8gJPPWpBG4CZ92zyGIu
	I8Rf+Brymv/nWlQZzHm3Jl7xYnvrf5HmHwr6r+BIwvq1OkD+nKQ7ogKLaabcc3w4087vLN8BAOX
	jjVmIU61xm+HaYNRAhCM4BcP9sgo123BXFIvt9U9tHBuwLNK3PbpFfkmXat6G2BFNTY9z+LGZde
	W5z6DbTrHXM56hJjy/81ctdsnvr2/MZ3iTRDzLTn7IrOf75W+tPksWFI0BYR0EkBUKENspIS4xZ
	vmJ6m8JWpFVD00nov0hrwGCmdz5taOjLtUNsRYno9tUriTg5qJ8cct2AfPXDPPLIR1fiC3ddppZ
	81wHx7ZwTE+pSg5I2A047UbnBIkL/o2xUYjoUS5w2r5iqj7Bw==
X-Received: by 2002:a05:6a00:3e0a:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8e9e9fed102mr6078986b3a.10.1797291167081;
        Mon, 14 Dec 2026 15:32:47 -0800 (PST)
Received: from ip-10-0-141-48.us-west-2.compute.internal (ec2-34-223-158-89.us-west-2.compute.amazonaws.com. [34.223.158.89])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef6c2c0d1csm36549b3a.55.2026.12.14.15.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:32:46 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v2 2/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 23:32:46 +0000
Message-ID: <20261214-raid0-v2-2@ylh440104.gmail.com>
In-Reply-To: <20261214-raid0-cover-v2@ylh440104.gmail.com>
References: <20261214-raid0-cover-v2@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>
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
before verifying that the number of devices matches raid_disks.  Move the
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
 drivers/md/raid0.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index 343ab69..67a602a 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -73,7 +73,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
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
@@ -137,6 +140,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
+
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
 	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
@@ -195,11 +206,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

