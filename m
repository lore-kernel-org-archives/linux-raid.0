Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142078;
	b=0zAzQYHIf50x/WpZpqj8U6eIruewdOVfgRzLPKO0GnVKNL/75/TCBu5KKRMG5k1+6MsL
	 ViOUMyVhR+SQxmSAXyNUiKVGEg2Ctb/E3J0kXvaqc/enAVQOYIHHOvVHYoPlUz21RW9Dk
	 XA5DG7BZi+HLug1Bk6FMl/Y3Uk1+LlGMpnfXk4UicaTtVECpJPlO+pQkV/Kv5JWjgp4Cn
	 Uj0S6m9Sv4YxbesHjh6/S2yb68tr64EPf6oHuGz2h2Zz/BmmxlyQfhRNYwcSdn1hybevY
	 dHvALx+fopd3mt681aObHefD8Xfv+9cadfX+DVDb3HhQxNVimpH+jTl7ID1zt3BH5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MZkhTLIQZMq8Q4l1GkztkqErJ6/QWh0n7RAYil05Mgw=;
	b=VG1Pvyj4OBPBm9YFGw3sMtyGVZXj3s1FSAwQm6cniqYjhhB1bWaLvFZIA7RrN10l7NsD
	 z+bk0NoZjlvh2vCAGYfV8LN/+NTsFbzYZpqeqF29o+e82uKJWpNX+zfG0zqoeoHr9R+KY
	 RXue1Dn1/zZ0umkId9lSVhUuVWgIz9l8JmINE28nWimk7dsHqoIVelvSZlgTxxN6KepxN
	 eoiepzrA8DVTC420hh+LTyNzbu6zER6mI47QQtSewDO5ceycuSX05cuvSlaj7kX+/gzmE
	 twEf+5J7LgLXt2YIHY4Gz1cg/rLf9PDVkvXrmmXsoTILQu1BSAJfLVpbKEzuxXIWaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LR9pnmyN;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDBE606A31A
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 19:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CDBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LR9pnmyN
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so16343845e9.1
        for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 11:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798142077; x=1798746877; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZkhTLIQZMq8Q4l1GkztkqErJ6/QWh0n7RAYil05Mgw=;
        b=LR9pnmyN8zaB/amm6r8r6LTbFpXcBORjmAMPsfgzMVeJtswEL3KHOfD8YuhgfW08oh
         mtp6LCN+5+wtx6z0nSGSvf1w7+YhVgo3oGGX2/WTvqWQVzoQOds3zQkjbhz7K8ZvxC+8
         AubcCCcgfz8EUguulXtJyASp3hJsUbS0vI02vLw/QhIGSE+y+1zu/fWjnbym1lNdNOhb
         FLvnzhFWuwc3e3EGdGT+8fRmq22SkTxyJezInTYuLVP4S2laBnyL8jzqH7cSIEwEf5UO
         ZKSAn7pvLdf59yn3ZTng+GwNo5W3D+3EhD0LJRDUGvuNxZRnwp8ap0RjLZuXIJI+N5iR
         It0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142077; x=1798746877;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MZkhTLIQZMq8Q4l1GkztkqErJ6/QWh0n7RAYil05Mgw=;
        b=mOybF0txlZMChCW1tWQrClB3GfzMns9Tf3EUxddSg5LuOdtaf+4deBgya4B3Tu+ld7
         LjKAs6wFadE2PbAVAeEfl+hXKUHhp2vK87WgROcV5yAx0izltOOH2RSZesP/DNQoeKJy
         lfTQRVIl7K0qd2maoGRTWtivy3k5YcubOmlwdAif5ts3HsMtbVMrV/5oqVHHtdrqLBa9
         T4FJH021dxxHaq7LS49YBlPint+0QPYxF53HYaW178MdHhe2sAI9sPlrNN/yJzWn/Nv0
         eufx/252j6ByxJXQixx++zmBozmzl9y4PyRGS6yaPRF7Gc2gBmqhxFGJM5wn194t52xF
         rZKw==
X-Forwarded-Encrypted: i=1; AL+hErEIkB3Q1aqTvjpHFRJlijrTStdM4GfdPLWeR0z7DnfSmibV3riIi60ir8L92jDZeD0CzX0EIu2H90VD@vger.kernel.org
X-Gm-Message-State: AB4q+uHUWXVPIHJflVrp2nlbjBnG25ueTu1wv83lSz7MXipcu6p0KtYb
	ocTSPLUMVq+GZwzRJUD+haIN+8qvpMUIeWeSop5Q49olnJ0p1qPCFJ+u
X-Gm-Gg: AZFdTZc5sFIH/4PVhz9jFCIZu5j77HQVXjo0VWMWAnR8emeFfdquI5ZYBxvfpKV5NBC
	VyM0XPJenAYZRF6E7cBsyKcapw03xQ0MNRURrTWMjAABQSoP6G9VoOXlXz4RVkyO/VEXbuajdem
	GR44QgcPqz4G+pYFeJ6t5Tj0k6w+A+WlU0bkP1pjDmPrbn/48c6X5YXXwAy6WxdVJqh4dI5G0Tv
	vfz5hIKQP+s4YSYzk6tPlNPf7QRgrGvRQtqKg3GZDZYjKKX9kt2sYkcW2PU7kWSowdLmq1Kegam
	PlvXvHcoTdi7xZ8ruPlCvDQJrkfmZnxy/scC5qGRKh+DONyQL2z+oToK+LN+Iz9OKBWTuvJANcq
	xIIIl/6bYQrUhL/0kVF3F+KPPE4HERbKT56Hc6RXzyrzv3WTLSPo6L7pvNuX0XkH7/9Uaa6pzyE
	PtxKMoDSmztQlKsgH+9IlJEiZOhx/lLFNQaIx0xEesOKu+vJYATBfz2f0aXYY8+aNTNlh3uvLGb
	VGBs2Yme0SP7HCRcytqq122PCJD5jhv3q8hVhHztV29OzKP/H8LzJQdD4zCd7xqg9ljNSKr0Pow
	PC20sxVHvxfe2WSpJ8jyveTdD/AuYJ9m5zeewfJuvDwZKMZBuw==
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr157228695e9.20.1798142076745;
        Thu, 24 Dec 2026 11:54:36 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm22291942f8f.48.2026.12.24.11.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:54:36 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Xiao Ni <xni@redhat.com>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yu Kuai <yukuai3@huawei.com>,
	linux-raid@vger.kernel.org
Subject: [PATCH] md/raid10: fix use-after-free of conf when ending IO
Date: Thu, 24 Dec 2026 22:53:48 +0300
Message-ID: <20261224195409.1859651-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ending the master bio drops its active_io reference. mddev_suspend() can
then return and the array can be stopped, while raid_end_bio_io() still has
to call allow_barrier() and the completion handlers still use conf and rdev
in rdev_dec_pending().

Hold active_io until allow_barrier() is done. The master bio is still ended
first, because quiesce() callers rely on nr_pending covering its bitmap
accounting. Drop the rdev reference before completing the r10_bio.

Fixes: 820455238366 ("md/raid10: switch to use md_account_bio() for io accounting")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
This is the raid10 counterpart of the raid1 fix by Haoli Zhang:
https://lore.kernel.org/all/20261224035514.154938-1-26031212468@stu.xidian.edu.cn/

 drivers/md/raid10.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..b4cc9fea01ef 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -330,7 +330,8 @@ static void reschedule_retry(struct r10bio *r10_bio)
 static void raid_end_bio_io(struct r10bio *r10_bio)
 {
 	struct bio *bio = r10_bio->master_bio;
-	struct r10conf *conf = r10_bio->mddev->private;
+	struct mddev *mddev = r10_bio->mddev;
+	struct r10conf *conf = mddev->private;
 	bool returned = true;
 
 	if (!test_and_set_bit(R10BIO_Returned, &r10_bio->state)) {
@@ -341,14 +342,19 @@ static void raid_end_bio_io(struct r10bio *r10_bio)
 
 	free_r10bio(r10_bio);
 
-	if (!returned)
+	if (!returned) {
+		percpu_ref_get(&mddev->active_io);
 		bio_endio(bio);
+	}
 
 	/*
 	 * Wake up any possible resync thread that waits for the device
 	 * to go idle.
 	 */
 	allow_barrier(conf);
+
+	if (!returned)
+		percpu_ref_put(&mddev->active_io);
 }
 
 /*
@@ -428,8 +434,8 @@ static void raid10_end_read_request(struct bio *bio)
 			uptodate = 1;
 	}
 	if (uptodate) {
-		raid_end_bio_io(r10_bio);
 		rdev_dec_pending(rdev, conf->mddev);
+		raid_end_bio_io(r10_bio);
 	} else {
 		/*
 		 * oops, read error - keep the refcount on the rdev
@@ -552,14 +558,15 @@ static void raid10_end_write_request(struct bio *bio)
 		}
 	}
 
+	if (dec_rdev)
+		rdev_dec_pending(rdev, conf->mddev);
+
 	/*
 	 *
 	 * Let's see if all mirrored write operations have finished
 	 * already.
 	 */
 	one_write_done(r10_bio);
-	if (dec_rdev)
-		rdev_dec_pending(rdev, conf->mddev);
 	if (to_put)
 		bio_put(to_put);
 }
@@ -1551,8 +1558,8 @@ static void raid10_end_discard_request(struct bio *bio)
 	rdev = repl ? conf->mirrors[dev].replacement :
 		      conf->mirrors[dev].rdev;
 
-	raid_end_discard_bio(r10_bio);
 	rdev_dec_pending(rdev, conf->mddev);
+	raid_end_discard_bio(r10_bio);
 }
 
 /*
-- 
2.56.1

