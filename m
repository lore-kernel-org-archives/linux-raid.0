Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457747;
	b=BqL8ydMQ/2OxCXlaG9aBEw9QII6MHoFbba8zAOV6+nemBXw9rEoFdIgFZfMMv6mMUEG6
	 gK5EuiZYuBEqTlgBhXy9P3H0L+kkiILgOxkOWqjCrvBb4Kx7jxSymh71HzAApFIN2wSsE
	 X2oAFHMuCnbwgTV2LbjpmA58xjY1VR3WVO3qNDlFypz4D/j9ZnZAdX14ZQaL4jbXd0v8T
	 8XICcQTdlR+9OZACGLF4aBaMA+DyXzCNwVUewdM8VKhdnqUCZZMGnL+fZgklOYAZy9QEG
	 HmPg+p/3T+igCQDOmcEUtQlh7XCO0+3kQpb1kOoL5G+RS+GOAPwTNh+kOxonsvCUm1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gZR/17IKplbDJa31EPW5KViOa+5FWCWJx6pKDorhXw8=;
	b=dubiyhEts6xM7oN9kOvpTlhpsk1rBSHZYbkwoqdXrs+wdET9IO3flHr0x8RqgXE9Q1F3
	 6znZkW7bqvWdRHXdpfRtX1KTZFg5Ts9+ryKlzFnzi2edFtodR1w0OTmVFCBYmFw/16qkg
	 yzeFu6PgtFBzgEHAz2hISSkylMOYaaX0JiG7pXGKpGzUj2J5UOnTt95rEclj/w706RvNB
	 X3ffxoZY3Ui5AjZB2dDLxKvTA3Wu5vW7sZ50MhJdzXFQZYnWnC/kmlfNQZqGIIfYZyv48
	 0soi6LHrZoQJt57Jjs91a9MDPdNOn5CvBkxWNyTvbgAHej78/35BvIGUfelurlRwkHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0T9Cmfqa;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7808E606A31F
	for <linux-raid@vger.kernel.org>; Mon, 28 Dec 2026 11:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7808E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0T9Cmfqa
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1540b4945so1278580f8f.1
        for <linux-raid@vger.kernel.org>; Mon, 28 Dec 2026 03:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457746; x=1799062546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZR/17IKplbDJa31EPW5KViOa+5FWCWJx6pKDorhXw8=;
        b=0T9CmfqafCEg+7lHUMjFuXl19iMHDJedJlxjmf35eYBTil3lJjM6CVHAJUl21PitvE
         svlaRoJ7LI52rowmadR2z0J5BMptzA6yca0+1+oPuqAtlk2VzaIa6P7icSivcE07dkm6
         M/tfcc227miRlKI2umN4J5Mjbrq5j9nWTqa8aw3sohV4Aa3UiWjo6/VrHuXNLlHTo1MQ
         lmdwUwHA7Oo9H/TUYJ38KIUnceNFRmLf2fJm2LLLCpRLVgpOVHPEB+MUfJr/+2kMLlFe
         hr0FzmRLqDrlOepIoaJlyZocIHhRaoHXzYkHtcgYgR+mbYySHAL9xsGAQfD0ckuSZWQf
         gDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457746; x=1799062546;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gZR/17IKplbDJa31EPW5KViOa+5FWCWJx6pKDorhXw8=;
        b=jqQChOCCv2x33KH2zGlkIJtmhTdS6wAsrdQbjMtplAFDmuPlk71S91T0q8XFiQ185e
         baTHidYuWo1OaVdlJmaoyMB73IunDmNZBu7u7sWa3GgXPnxO8jFkBPZXNqdIyhMAxIHP
         Sj9O/ERqsmNpmzIcgSY9NMbOczAdUIxCzsKrDvX5y+GWJ9MxatRtLc20wsraBa8uTc6T
         89l+u6UPDz3GuazpN65TQ4smN87P3HDYoGyVdpQ9yVreUaBuFi00ghVdF/1vZzm0LtiH
         g5ukDyRK3BTqaiPVEWb/iSzsOWM/bKQt6VJA82tR4ZP1nGor/oQxA3waS2iMSzvEdXna
         4noQ==
X-Forwarded-Encrypted: i=1; AL+hErEkWZjIEWKz+c4yy71HzAt1UGEnQi3A0Y4G5UDGWm4N3tUUsrpdDaC3Gyn7ETGzjjKIDljrto4t6vgi@vger.kernel.org
X-Gm-Message-State: AB4q+uGRwsKbfALtqTmeaI0q5GPgpJaJpE3ZGVtyWfKdq5aUYmN7LNkL
	ydoOXQXIrxzvmC274NKUDiFf5LXhU8suAXU4I5Dzg8/V/v1klKhcegdU
X-Gm-Gg: AZFdTZdUmW9U6cu5pzjSMvmgrlc42JdM1b2gnhHHTSHTWJeUGRb1FsZuYCJn8AuZxlY
	RJxeNjNCyDJvvYADfT3R7nUHR+darw/Y6zgtlrD2JXJe4JJNSN2HQmbKr+lZY6mhaCy6tQexN3f
	BCqxyeGyRUfYrnG5rkQFHQOmsJFB8d9yyDNlkEA4WoIV7LH4PblDtayJBUFzo7MVIka09ivdQAS
	sf6Auwf6YKaIGBeR0Z5mMac6N1+aArlBAhUHjDD8LdPJiMiUreYu2CxrDrvSUHzxuwQDdSOr/1z
	nvrEc+fsmZv+rvoHRLa5czGxLq5HTda2D8NDk0hion3UcIp5x3kCgLet37JS2t8HToAtXPKBv44
	fVufglszeRI55zZ7CpjlT9KykgmPjYxSfi8p82jAl71o47Zmg+IOuYwQRRzT4H6tVNG84J2ypFT
	z1jfNZijHFSszRkeNS/MSmllexEARYVZ2P3APXMlJ+QAYgre9QNnHEcdCg9VR0wS7TfV8Q3uO5H
	pO7NEqQOiUmpsi98bOI9jOs0PbfhjRBe6YFUPt7S6c5/XJNEXpEDCzvAQZO1bl6bLRQ9vNLpD52
	8cnhiV5Tzq5+r60s+9V6glnkuJ0Sc7FqpU/Ds/7vMXSWYHIP
X-Received: by 2002:a5d:5d0c:0:b0:49d:78ad:a2ec with SMTP id ffacd0b85a97d-4f00dee9088mr29398984f8f.25.1798457745665;
        Mon, 28 Dec 2026 03:35:45 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm44333652f8f.47.2026.12.28.03.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:35:45 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yu Kuai <yukuai3@huawei.com>,
	linux-raid@vger.kernel.org
Subject: [PATCH] md: suspend the array when stopping it through sysfs
Date: Mon, 28 Dec 2026 14:34:39 +0300
Message-ID: <20261228113512.254620-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

md_end_clone_io() drops active_io after ending the original bio. Writing
"clear" to array_state doesn't wait for that, unlike the STOP_ARRAY ioctl,
so mddev can be freed before the reference is dropped:

  BUG: KASAN: slab-use-after-free in raid_end_bio_io

Suspend the array for "clear" and "inactive" too.

Fixes: 1b0a2d950ee2 ("md: use new apis to suspend array for ioctls involed array reconfiguration")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Depends on "md/raid10: fix use-after-free of conf when ending IO" and on
the same fix for raid1 by Haoli Zhang.

 drivers/md/md.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 73fe58cf261b..70496de5fae3 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -4805,6 +4805,7 @@ array_state_store(struct mddev *mddev, const char *buf, size_t len)
 {
 	int err = 0;
 	enum array_state st = match_word(buf, array_states);
+	bool suspend = st == clear || st == inactive;
 	bool set_closing = false;
 
 	/* No lock dependent actions */
@@ -4853,7 +4854,7 @@ array_state_store(struct mddev *mddev, const char *buf, size_t len)
 		spin_unlock(&mddev->lock);
 		return err ?: len;
 	}
-	err = mddev_lock(mddev);
+	err = suspend ? mddev_suspend_and_lock(mddev) : mddev_lock(mddev);
 	if (err) {
 		/* Interrupted before any teardown ran, don't leak MD_CLOSING */
 		if (set_closing)
@@ -4930,7 +4931,7 @@ array_state_store(struct mddev *mddev, const char *buf, size_t len)
 			mddev->hold_active = 0;
 		sysfs_notify_dirent_safe(mddev->sysfs_state);
 	}
-	mddev_unlock(mddev);
+	suspend ? mddev_unlock_and_resume(mddev) : mddev_unlock(mddev);
 
 	/* A successful clear must keep MD_CLOSING set, see md_clean() */
 	if (set_closing && (st != clear || err))
-- 
2.98.0

