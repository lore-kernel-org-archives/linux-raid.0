Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769644;
	b=wXguyC00/Je1JUaQulF+BQ2yqg8FK2XjtzwkggeEK5/mf0R7o3qulzFqNcjvgP9vPB4J
	 jnrvk/bpyN9A8siGoqUi64cukeH4YQZD4q6w7iLRTqzj32bYN6XPKixQrbsBVOPy8JNKx
	 ZlVIab53Lb+rBJotIzz18Zwpzn9D2XdUftzZFxaNChUU872xuGSdeHJfgMxSxOhIVTJoF
	 B8hLF4E9KbpBqpYg48suaoWT6Ip4kPLR8q/6lXlPzb2nkGi8ek+Edi9yWdSlhhyhyB3t7
	 jkycdziMlywdfd4mZ7CvpQRkVPFC+FvBJI/DgTlVMncFsrADJzmJ4mA8dPo9UrZTsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WR/fkiYQrrHIcu3mFokv7IOK+/7N5Fq/Ej03OTTPGgY=;
	b=FABwJm5Dc+kWZwIzLqLGmdyaxoLBnu68luyxG4ZPHaBq8Y3OPkFynsziwyDjVSxRoF5P
	 44rWTD+D9zYnx1QCqe30npW6GtFQL7B14yEx45e5EXCFJH5EOymlJDfhdifuFCUp+QlRJ
	 gm+63KLwNmmXqqoJI2e6CLZw3SGKpyYIy/QHHcRYgwVkhJ4jLWLteEuCyZaXl3oVMeuit
	 lW1kLvMHOS//HYv/eIjU24gvJrZAtCEpbvXOECdaOydqsbFkWXGTqjvVg5GUHLc+lJJYP
	 98itsCFa6zt2qFdCNtUN3+M+doIr1GGYzUp8QKJzpyzpmnMMsp1AjICSGv2xJ6vTPaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=pl1VIZfu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2EF606A31A
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 12:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=pl1VIZfu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29671065e9.2
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 04:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797769642; x=1798374442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WR/fkiYQrrHIcu3mFokv7IOK+/7N5Fq/Ej03OTTPGgY=;
        b=pl1VIZfukh7ZndTLGCLM2LPeHXURLypGWopmxnaO3GNbwZCra3ZEmu+GfHlgtjBh4J
         RKmRUOoya0ef8cEIFFSPEeXFIH5VqYIc1iSzH+fvhtzH8bpXSm5YWWzhbAS5Vuz/5Ago
         P23SapIcrIOEzLvq+aC1ou0wem+YD9PEBpse9+PsuVxNUB+hhXyf6PCXEp4WWOoSOLv7
         2WH+5+PYDdCM9pJSesf56vxPUxCpw9fHHARYgKzyt31wuyqJbRy1Ig/2DbhDCLDqRbDk
         zZ8hGV2sfxZQfohTojK1rBdusQG66JcPRi47UvRAsVPlHH/Z3kfT9RWZ0dd+fBmNOon9
         vMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769642; x=1798374442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WR/fkiYQrrHIcu3mFokv7IOK+/7N5Fq/Ej03OTTPGgY=;
        b=aqiezpvKMHJy/pHG4GPb3D1yuzzi59WYTEctUOHfWEyFvnkcQjmzjWyYP+WztCMFeJ
         qU1UKXW79YGaB908aXE5sqa3w+FS2HlB0dt8S1sGPHFgIPaqmYFZeFTY0th1Y3FdHY+H
         uESPK3rM+11KNiUo1aLqjMJnMocyGftWuI2KZpdLw0BtF3P9q0nKwuh51fNgrdUFhd3R
         WzLcIZa4255YLDmxRiMafkeEmq4bIS6vMZrdJxcWo64MxQoq4cOr0Q3ERRIB4R/dgkxr
         IRrSJ0HmlE0lm7R4wOwsv99MxDCfMd9bwdw34koolFq5eeUeAD6ShkaUZCNBRUVsC0yE
         KLVg==
X-Forwarded-Encrypted: i=1; AL+hErHs7s2bIg0vOmMNIQB0hx/w1rokayZW5tBi/oWKCNPHJKCsLoF0e2zeuDzgbBvYiEqoVdH8fuGf/pZF@vger.kernel.org
X-Gm-Message-State: AB4q+uEVXqpmmOmrryQp/qk6aKTCUUaz8Qbr3V/D7wCxHBGqOf5H0+C/
	MluXuGYWt4jgPeNos6CifQDnJH964ZYfJtRgcrPa7msCzTw9qg970xI8UG3H/xfsLA==
X-Gm-Gg: AZFdTZcu8of5DqDbVa0BVqApRzWvY8eaqDaZ9vKFMH/1K+NwjeBLrodtyO6YZ1SKVjW
	bubHZIXnuUWOPiuCpsa8c1Ef2DexEDm6Wjk0qyGCFI4XFYeNfEto5FFSJC8eqCVnj8iu/QqzVJD
	JTJTRMIC+JeAlS4nKgB6UlMQ8RB+axR0PFuYi586PrGjjeGbYEiSXyepjEHi8mGXiEM/4RghPl9
	ANJmkc1PFO93jnIFUvs8t9Mvhk4e0+dyfQyDikPDCGhbzouHPIjP7+C4WIdY9HaXgCYhYxOklDK
	l3xelnmOafOZYYC20/4xN46g0d8/ymdYycgT2+V762IalBA2EKwVsVbSB3MjSLAnJGZUma2CJRI
	OadnOaC/Kx8lIo78UI5vr7XFBiXu6oCU9dqKwi1XkqPVuuU0KDqormu/6ZzDz8qj6DbZWEMSoRf
	4krAqUPGGjA4X3/fbm2zPbsfuzCexusiSuMGxocim+FuJZ09fnaakv5YAXrOQlq42ildp5gj7DH
	TjwSe/C/q1kwYzKzMdf5iuxFifWWRxU2CkE5gX1YIcjTlzN5NNOvZk8+NiWDXGe2bgGi5zMms8a
	m42bN0DcR0/wt+F0ydImJHxR225MLNb+N/JlBCb4
X-Received: by 2002:a05:600c:37c9:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdb2568c02mr63533515e9.25.1797769641678;
        Sun, 20 Dec 2026 04:27:21 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm139018455e9.7.2026.12.20.04.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:27:21 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Miroslav Cimerman <mc@raidlab.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] md/raid10: fix deadlock between resize and a failed write
Date: Sun, 20 Dec 2026 13:27:01 +0100
Message-ID: <20261220122702.238346-2-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220122702.238346-1-mykola@meshstor.io>
References: <20261220122702.238346-1-mykola@meshstor.io>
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

Resizing a raid10 array can deadlock with a write that fails on one
rdev:

  size_store()
   mddev_lock()
   update_size()
    raid10_resize()
     __bitmap_resize()
      raid10_quiesce()
       raise_barrier()    // waits until nr_pending is zero

The failed write stays in nr_pending until the superblock is updated,
and the update needs reconfig_mutex, which the resize holds.

Use freeze_array() instead, as raid1_quiesce() does. It does not wait
for writes that are queued for the superblock update. It also submits
the writes on pending_bio_list, which the next patch needs.

Reproduced on md-7.5 in a VM: one write error during a resize hangs both
the write and the resize. With this patch both complete.

Fixes: 95af587e95aa ("md/raid10: ensure device failure recorded before write request returns.")
Signed-off-by: Mykola Marzhan <mykola@meshstor.io>
---
Not fixed here, raid1 already has it: the resize loses the bitmap count
of the failed write, and a later write to the same chunk can hang.

 drivers/md/raid10.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 8a3bfd0421d3..01edde931cb0 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4093,9 +4093,9 @@ static void raid10_quiesce(struct mddev *mddev, int quiesce)
 	struct r10conf *conf = mddev->private;
 
 	if (quiesce)
-		raise_barrier(conf, 0);
+		freeze_array(conf, 0);
 	else
-		lower_barrier(conf);
+		unfreeze_array(conf);
 }
 
 static int raid10_resize(struct mddev *mddev, sector_t sectors)
-- 
2.53.0

