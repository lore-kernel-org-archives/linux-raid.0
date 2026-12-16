Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418153;
	b=2CTFzkTO3mk0rGidyjjapuz/AC1JUGl4vHDmUMwWsRQrbTY9RqMQ85kAPLCeGTYPmkkG
	 5H2gKzeVOImBCyhWP31szQ93c3MhuTzgHMJ9mqWjfL4xZjNxEir+WZanFCLe8EtBMif0z
	 gKNwtLov0vgGyljb/H7xDj+pdNsUuhY9zw0YUZaNOwPix86rYzCDN75fbWv4ftn4U2W9X
	 uKuO4AoJhJgSXAxLjGRtfb7P9Of2WNc+XhYudp7npuNBmHcnpKCGAvPr/8YBq6H55/8Lu
	 KOYAKI9+V0stGfQoVG0JC5czLGl7pmipT3PtaA+gOFESgupwx/Aa18tlStOw/JUujGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
	b=xGMSLLn8JoIb6k+jPG3hxp/jrjv93vjgNcp3CYv7atdIZ0j7ZF4I1HCYCOvM91gC8WxW
	 cR2eupM1MzIoKfxXa4npP42qOsiA0vribQeJ60j4Obh7MvcRL8TsRiYynaoc5PotNEBO+
	 gnJys4h9QcK7HiB7FIBilvMQFvMm16fWRds8mdZyeU3FjA0nc6tpJbbzxqghCgYRL3Z6G
	 1811CiGkzU3CD2EwAcvqpFoN8ZVJ0NrbIsTQa8a7Jw+4KPNs1haOx8liXFQUO3djrr0GH
	 XvoMXBeBgwzUWJ3emQV9d34NLQA597J9TBSRQvgh2cUB6igjIfTSffwdFvktPk4U0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IVIT1pzg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7ED606A336
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 10:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IVIT1pzg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490b7266f7bso147409f8f.0
        for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 02:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418151; x=1798022951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
        b=IVIT1pzgoRoDmyLoZxZWdgkWjBFYOXKmyIKWWXdBVGDBRvktqzust32VKc/MfwSjxl
         wHhEDSWpPMYvdx94/Fjtk0351EWeMXAbHLwdwIYsa+ZxJPgXl2FluqcGZvan+xB4UIuU
         tSh8QMuyHBO11zadH+Hgnnf06oW20/Vh1P6f9/IUoBHOWSxwx55hjZarLhQMk0Y7Wjsz
         BeGI3/UaKEEYotgbq27fGPLAq88rL45PtKwkB7rbIkjlaXrc2Ugm33xLMHdbdslSP0v1
         kU9ZQbFZ05QgWxxDkF4R/X/Lz8y4ybBBcWgmak2EkRmeEKbhcAQW0UyaiH/gNrMBOPtT
         Lu4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418151; x=1798022951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SCEac6pAow8r3W8Sp6ijRQTqMIs3ceD2tsY+nWBTrF0=;
        b=cMOJy0mADKJdh3m2kVOLmUEAchyyuOyLBo/remPrUV/AUXgssvs1QGlRcSR7wUBgmd
         n97e3xhEXQTsEXtT+hrL9Q9gySN09PR3mWEuaqz40ANOLS6Hsg0thGuIbMqe0dJl7Xrx
         fHu1uHWoAmNOx1TSAAcI/HvGf47MlxRewYVVa0XbeV0wHI4qkDLzgE5rwiONds+opMAO
         BRvwh8vQEPi7hGwq5YSqKB8qeRtKH5L8cxW646o2NfR+GXCaTfY4g9b+YP7RyckXpEoz
         uZlIeLHP2Y6gsbhbj+QmSGqXwMDxKVwxi0QGqunNK47suMwMe9bgG8g+B1Yt6Zq2vCvc
         oM9A==
X-Forwarded-Encrypted: i=1; AL+hErEU3PPUoLSRdYMf3DCr/I6/3o8RvEgunE83680/yLKBSbFpVI7fUALgdBF76E8i4yfDl50Xrj06CV5k@vger.kernel.org
X-Gm-Message-State: AB4q+uE+vvYaDFraU/AWOV3aMggcS/wyjYhR51YIm9pOVZPQ9Gtf/xg4
	ensPLsI0cZtYSNWLavOEfZ0RJsIO+8rf7nsrfZL2C5pmS8kTn6I545tnGCXECe4JGzg=
X-Gm-Gg: AZFdTZeGXKQu2E5wHRWHi3UAlalb37uUbzv2u12NlfBkZMQSh6VWuYcq85Bt+4mERWP
	k4RsdBzbUvVW1V4hUz5fOaDfFQeLJtQs3J2Gk9GA9ZHp9XIHBG3s0etXI3CD+Py4n8bikWBiuK3
	hu9TDOey29FeSZzWGZWuUv9ZoW+C5FEQ4EB+CcVgKDIIpSzAALgOlTLACvhrkkzw1DuV4tTVEMM
	kHu69lKRikfSySAmzJNbI/qw3p/ELDynyKjK8wHU/ybLjdogKsl1HlhBuwGOwHo91iXYmDJC5Ye
	Nb8wktJ+ygLovXussn9SAyjghQNDbOZoa1Qx8c4VBzt9lS522QllT6/dUEx96CTyTywOP91O8o9
	e65GLBwWzyBIAu52WhVvXm1eppiqRWyavk7TlDBdCBw7E4WmO76vrdJU2DBtKNQ9F2UhJL/JQGu
	B8poCRWqbBcW0EliK45E53JtdzYnXlgUvbBykUCtpi/6TyrT9GOaMK/B9OwqVCoGjxJUHVw67GS
	wwZ98i/I5iq3wu2NZxFCeFgf1U94W5lxKWzg8Ae4rWdN5uO5BV3uXIFdk8n7NSMNtcVuhTT51ds
	kwbG/3oiAFuVeCqrKYsbATg/DFwv2kUvI1vDBoCSkqLsD53vuA2rmvIMmbGHoZd5H1UGp3akCWx
	Qr65w6IAE334JM1xXqOc=
X-Received: by 2002:a05:6000:2c0a:b0:4e8:fa8c:7b75 with SMTP id ffacd0b85a97d-4ea5c6fd08cmr4142129f8f.5.1797418150756;
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:10 -0800 (PST)
From: Jack Wang <jinpu.wang@ionos.com>
To: Yu Kuai <yukuai@fygo.io>,
	Song Liu <song@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>
Cc: Li Nan <linan122@huawei.com>,
	Xiao Ni <xni@redhat.com>,
	linux-raid@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jack Wang <jinpu.wang@cloud.ionos.com>
Subject: [PATCH v5 2/2] md: suspend the array instead of freezing the queue for limits updates
Date: Wed, 16 Dec 2026 11:49:08 +0100
Message-ID: <20261216104908.609655-3-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216104908.609655-1-jinpu.wang@ionos.com>
References: <20261216104908.609655-1-jinpu.wang@ionos.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jack Wang <jinpu.wang@cloud.ionos.com>

Provide ->suspend() and ->resume() for md_fops using mddev_suspend() and
mddev_resume(), so sysfs limits updates no longer freeze the queue.

mddev_suspend() only waits for active_io, but md_submit_bio() reads the
limits in bio_split_to_limits() before taking it. A bio already there may
see a mix of old and new limits, as with mddev_update_io_opt().

Fixes: c99f66e4084a ("block: fix queue freeze vs limits lock order in sysfs store methods")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Jack Wang <jinpu.wang@cloud.ionos.com>
---
 drivers/md/md.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a802..c9fa4e99569a 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -8669,6 +8669,16 @@ static unsigned int md_check_events(struct gendisk *disk, unsigned int clearing)
 	return ret;
 }
 
+static int md_suspend_disk(struct gendisk *disk)
+{
+	return mddev_suspend(disk->private_data, true);
+}
+
+static void md_resume_disk(struct gendisk *disk)
+{
+	mddev_resume(disk->private_data);
+}
+
 static void md_free_disk(struct gendisk *disk)
 {
 	struct mddev *mddev = disk->private_data;
@@ -8689,6 +8699,8 @@ const struct block_device_operations md_fops =
 	.getgeo		= md_getgeo,
 	.check_events	= md_check_events,
 	.set_read_only	= md_set_read_only,
+	.suspend	= md_suspend_disk,
+	.resume		= md_resume_disk,
 	.free_disk	= md_free_disk,
 };
 
-- 
2.53.0

