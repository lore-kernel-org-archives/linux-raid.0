Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651151;
	b=rd8S5ceAKUc+j3XbIA2YF+ZLFcBOgk2PMi/WUQEoL6dm5UyVnWfBswgmzIyGhOVeHB0M
	 dRYQHrUhA2YWmkWfJDANo+DygpXJCuwtqLoR6qQop7g18rC2Unnnp1AgcxQuX4CMIEuje
	 XywKu2lnyHEQBVntHXIUweYvLGLE44D98xFx2cs7IJ4c98gPdlxu+7OlaoBEdnHK7+EWV
	 XpARSq4KD1nixs+IHUiItP5J13mkw5l4xThZFqx4jqNjOijINc6syOe1kNcR4TLZjkDVo
	 pemQ4/orxQ2VNdt/zDqxeFD9YEIb+h7H/q1JST+DhlyAi22uUZIX7g37Cu1SpLGaOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2OkxMTpAoOpQj3TszEs61MpLpEsiqULdL/uuG242p90=;
	b=tG2YfPtnyXa4m+yxhBmLMnWZy+f2wzzjh4cV1ls9yy3c3QpTnqdBHMNgAddfTd9qVODN
	 mWf4RFNvKTaK3FoRV4JhzVamz/jobt86cUUZUlNJRHaYyH43jvU/Pq5MXFWc9jzEJ+jSl
	 lT9b7VrHskEZTnvNujsu6IFl51yrgCimxlZZjP61lBL6Y//gwf/7RlwzKXeWKtj14ephE
	 6l5OAp8wONDak3ViGFmdb9o/C+c0urP9Nxahjf8y616zqp+utx43yBI8iB0H6lKRZqnzn
	 J9udm7GqRgkUfK6i1dhA56PbgtzDPgFl+RDojWYvT3Wd3r74iFrPj5RbH+ilIUWHd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hl4nJ+Nh;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AFD606A32D
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 03:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hl4nJ+Nh
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413997581so1335261a91.2
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 19:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651150; x=1798255950; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2OkxMTpAoOpQj3TszEs61MpLpEsiqULdL/uuG242p90=;
        b=hl4nJ+NhS1FHxU1a5OHTXxzgIRYfqjc+5Fo0yz3eglWhq0RkVH9SY1+Z4kPuXh72Ew
         azFwW90ZuKMGoet9ZrZ0pftAVwJYncD7492iaee+tSnkAVab9pakxOc+eb+aKSuYdwYo
         1NSmJq46o7Kv/dmkyRoAn62vCM4gQIiDiQKT7ZdwL6AwTJ8mO39S/y5jPZINCjvs3WYp
         eckh8651Ruj/7FNTg00cZEjMoZ8jlXCqtsguow+FtWzQdx6en+RjEM97D1E1WYAf2zFX
         VFUHtbHUBj2rulTtTjx1YQiI1CAWGsHP8JfzvVxzIx3GAXSjEvkoTmaw9axPMjW82s3g
         9lJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651150; x=1798255950;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OkxMTpAoOpQj3TszEs61MpLpEsiqULdL/uuG242p90=;
        b=oZ31mcFhLrU1JnG9sinTR+Junph35johDHgq3zWjV7GYGbiBnppvhyk4BRcf56kOFE
         YI8q75MoVg8CABPUMyC1YecDfzcTNbfbVwmLqISPKCtpoqU1cZB4PCF4l2lP5D5aoC9J
         6GGYw5wFO3QtWDyf/4Rcf466a8ApbygE/i+hfBiFdQnkSQqDF0EQiHL/E7ijDIo0XW0g
         +RnHgEtoU81O8vuxut0gCpmfkvRI95M94MOvbCem9Gb9YV1vEtuwoSZll9CNF4G6u3+u
         IXWDoZGnFPs8nA/1Bk4L8xCEIx7RrHV0Rr5QeotbaUNxMYRgm/eQ8VhTyHC77JFr0+sY
         bLwA==
X-Gm-Message-State: AB4q+uFcJn9PNjsBWfwRPSkY9SAioX24Rt1ZU2mORtJzm5R56qTXyp1W
	bmGM/bkZjnC/WrMfL7yeZtWzYFIhiIP4uZbKZhIMEBu4BeDnZaPSIOZ6
X-Gm-Gg: AZFdTZeZuceodICXSupovQu8svygCi5t/rA+z0DnLMyesteNF7n5v4YElGvdd2HwUdA
	shcBtTz6E0VZ9DCwQRnOny2G5T/rMQA6YYpvleu6rdWP/2yiCYSXIlnqiDfPRefoTM0gr4GDZNu
	JpmpgfTClQA3b6Mlnj1sLsAnhLQ6R2BYox2cTwmEhgmQugrK62ngBnSIeDpkFcfJlRaD4+L/rxN
	4+5F9LOi5JNgkfscVtaFp7GQ6JNPEp8639wqHOycF7bpMTPPU1TxhnEGiRf+jTgUEoJPTjwYsIR
	9/XXa18BYKbSIRwkUqglYPqGWeSEpmYS4lOnw0NnDplUtVOorWqYQ20f7SE2LLJjWXFlDJKfLP4
	WtlOLdCT7nf9jXPhSIx6JC6WvaGPNCpk001XHg0RzgwKbl/Hk7+Rpeqjciz1u+Nx+smd/fzYrgM
	XwT6qymULWH14/7lpJJ0mOAoS9MPfi+fb3JTdLciTrxhMBCogO1ss7Kkbait47N6nxmgS0X9ohX
	ZHhsi1R5lDKAn4MtpSsrUhtxYB3iNCjrPY2FRRfC3wmMx6JnIxOrItUwaiAHg72yAJm93he1Kbf
	oR3aqR3UtiG5xMJ8OfuqbqzK/Xwo/r1kJq9YP1LmuklZBcbu1ZobPtUmcbppybIzuxxTEyaXbF2
	SI5OPCfjHzb24U8pC892s7ji0T11L8bFyl/5i7tHfYE6Jutcget/CYWS910QKW9/hCrV1dRoGn2
	cQEPH8k2Yx2TpmCU9EllU/nroNg/BbaxvS+ntLMsqeYgCtXuLxEbMGtYkDK5FQt83WhbcN/YzW7
	Nd4ODovn2tPHZpEutmsblyMz+d584oWphzlDo/O604=
X-Received: by 2002:a17:90b:39cf:b0:3b4:184c:c20e with SMTP id 98e67ed59e1d1-3b9b3490795mr463405a91.4.1797651150114;
        Fri, 18 Dec 2026 19:32:30 -0800 (PST)
Received: from ip-10-0-137-6.us-west-2.compute.internal (ec2-3-42-157-91.us-west-2.compute.amazonaws.com. [3.42.157.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm212166b3a.3.2026.12.18.19.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:32:29 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v3 2/4] md/raid0: validate device count before allocating devlist
Date: Sat, 19 Dec 2026 03:32:29 +0000
Message-ID: <20261219-raid0-v3-2@ylh440104.gmail.com>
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
index 343ab69..e119691 100644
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
@@ -136,6 +139,13 @@ static int create_strip_zones(struct mddev *mddev, struc=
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
@@ -195,11 +205,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

