Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101229;
	b=jG/5bvKi3ulBX/GoQ24MgtmrEaOLTsb5xeYXK+LC6mKw9ng+sOaqXgCTji6ozd1Y2t9W
	 R5bav/d6mRGILnp52IMHkzLr+8sYrQHfV41983aTR4xT/YZ7rhFU6vQ0y/RAJQrYaVkLu
	 RRhkNLMlj0EHpRnuwQlNl3YNJodvxsFVBfwlctMdMZKtTetu1ESPPpriqHLqxETrodI5E
	 B7jws0fvA3vXoy9Ch/saVPdGvMK4Py9KClP+k960AL9qgb49UCmecc4Bsp+QTnDWKqerp
	 UU23RulZKWiYnGYYlb90YB5vChM3Gm9FaRpK/PdjbSokTZFZRrYxf3XsZhEvMOwVlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=HibXX0Ie7LdG466KMKL9L0Ds7YzOUTnWDcGL8h+gaBc=;
	b=f6WaCK2vFxNvdkrDx5vkh0bHnTolmuYDKCkUPMW7FvMWA8fuhEMpm0pNRfF9UQ/yNU4Y
	 NoWQNqpyUdFdUnyVbcB2OBnwNiXAHWOmN/PQD+/1mj6n5k/2b8N68t5Wtk77hzlhfFP8t
	 na1xDZ5f5alr1oKDJsdtOCbbi1yZVypWnHHpJevpRQyQN5b7J5eApEMx/Srb0c5GzhL2N
	 y/h7V6LUyPDr2usc1ZEwuPeoa9igBqptEM4Fvq9sccwCJi4LGK51IEMgSoRaBtASSkKVC
	 xLro/8eznmZBAynP482UxZHsKFBJOlJscP77mPDk7cGYJjZWSYZ9I+eFDeS8i/Wp0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e9/trfiS";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70137606A31F
	for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 08:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70137606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9/trfiS
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b931543721so1558400a91.3
        for <linux-raid@vger.kernel.org>; Thu, 24 Dec 2026 00:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101229; x=1798706029; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HibXX0Ie7LdG466KMKL9L0Ds7YzOUTnWDcGL8h+gaBc=;
        b=e9/trfiSBFnMVah2sIz1cvFvd5zWxrhWNfDTEX6xNtaRd8Sr4lG7NMJDTlWBzEJIZh
         ZF6/I/bwSdFcFeytmZfJeKpbGNFNRFiaME3jjAVW2zUze7iIYDBeIeEWQ5/RC30lszu1
         aF/Lhc5hyfHnZFLiB4sIi9JEyQXmCPTBhjuBZRUnpxlCGz3H2/WEYPMGEVvXLzyr3CYK
         wQAjc6mzYaDhQvMa40Bux+89JKS95aaeApFZSs9IyOH5t0w+BQtzPflZBf328n6QQ9LB
         GSH1s6809pV2Fbi8r5ERjjNvTDq8Q08319y2tgIne9wMan01E2zd+kHiS62dhQm8qR28
         fRlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101229; x=1798706029;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HibXX0Ie7LdG466KMKL9L0Ds7YzOUTnWDcGL8h+gaBc=;
        b=H4YrYhzkmF70dZL2OCT5kxoASnO2k02hHAr7nOEslwfrUH0wJ2c20qQqdD6uCN7UNO
         DeBDoNEF7zbRaR6dVy5Vw1OyYQMCPLgPrycxswFDrMHpfEF0nir47/a+4FoMRI6oRTNC
         ROBrdkzTlcac/LTmknl4+/GKI/29GpYwDNqa3lgj39cM/5Fr3ozv3taZfqnvgqe4OCmV
         VYuplIeLxurvIlhIjDqs/+Fdqjhei98/MrhKZTIz3qn1wHg/3D2nKeijnxkzMbcDbXf0
         lH98JHfwBWm5Jn+AUwgGwknm7zQ0YvIpJX7jQUV07yV3Q/SyLjISITMgf/AI49+nqchW
         VL9g==
X-Gm-Message-State: AB4q+uELrR0/Zpwl69cc+i6ShjZX0U8pxGh+usmJxNWHbaGYlMgwOzY0
	Z918VJrtwo9bukTGCW0DuD5CpKQsce+JF01JOw1hVsCtC+BIGnwOv26i
X-Gm-Gg: AZFdTZdAPawZanif8/b353eZjwGDufTubHcT3EMUh80apBEQ4hEqTkk+F6avIoOcuI5
	2sotFmjxzevVDSUVHx5/FyY+ohwbCO2A8B0WzPBIB/WenyKejn/+LD36HWeKuLIXtHRa4Jr4aNm
	9WnJTVcG4XJMNbREtMMaLEse3pH6uAz/8QQLhWeDnKcEJusRO9CZ7JzWQYtaQwQeevnf1TaxQi4
	Ens4k3m44HxKY4ofLgA2Z87zxZWiJzi/lS/ucUfZJOqDFEBqCkYcWf5294YY7IU7/uL98yV2Zan
	4xtNhE5mvZqd/DHNmo2uYdU9RomFHaI1RsXPLxfMEExX5HiEtinWYhglLvoyOy3NXzTjTFL/8N+
	NknFlXsMeSI0zWZhs3qXkVG/7nKKhe4asSCB7KyAvnpQPQ4kwpBgNd+tPM7sbQ6+ooFwxDY0TWN
	ZzWwxVPugYnXW+3QrJsVIGzBeH9JS3OfogHDKu8ulEPhthjFUK6Z+joGkhlpArMG54TcwrBPTwp
	UGL3hdNcgDqh7y4bOu8NZVutg0gwd9pZLRoxFk/tZi6duohjkIV1+dXUSTcTaqqjzzeRGY9Ks5f
	ZU0BX1NWqUJGW1mln0QdgvT47j9UeNJTXH92MLMQiF+2stARfgCFC59hPnB1XA==
X-Received: by 2002:a17:90b:52d0:b0:3bb:72b1:2445 with SMTP id 98e67ed59e1d1-3bbbb7d61demr7422390a91.46.1798101228412;
        Thu, 24 Dec 2026 00:33:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm12013528a91.0.2026.12.24.00.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:33:48 -0800 (PST)
Subject: [PATCH] md/raid10: Lower the barriers when reshape finds no readable
 copy
From: Alex Guo <alexguo1023@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>
Cc: linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:33:42 +0000
Message-ID: <179810122258.3849884.1373853974229660794@gmail.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list

reshape_request() raises the barrier twice before reading a chunk:
raise_barrier(conf, 0) for the whole section and raise_barrier(conf, 1)
for the r10bio. On the normal path the r10bio's barrier is lowered by
put_buf() when the read completes, and the section barrier by the
lower_barrier() at the end of the function.

If read_balance() returns NULL (no readable in-sync copy, for example after
device failures or bad blocks during the reshape), the function frees the
r10bio with mempool_free(), which skips the barrier release, and returns
early without the final lower_barrier(). conf->barrier stays raised by 2,
all regular I/O blocks in wait_barrier(), and the sync thread hangs in
close_sync() instead of just aborting the reshape.

Free the r10bio with put_buf() and lower the section barrier before
returning.

Fixes: 3ea7daa5d7fd ("md/raid10: add reshape support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      md_do_sync() -> raid10_sync_request (drivers/md/raid10.c:3193) ->
      reshape_request (:4689/:4694) -> read_balance() == NULL (:4703-4711) when every
      copy of the range is Faulty/missing or has bad blocks. The barrier stays at +2;
      close_sync() (:2022-2028) then calls wait_barrier() and hangs.
    
    Similar fixes:
      393d687131d8 md/raid10: fix writes_pending and barrier reference leaks on
        discard failures
      The other reshape exit (MD_RECOVERY_INTR after the metadata wait, :4679-4682)
      releases its barrier; the normal path releases both (put_buf and :4806).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/md/raid10.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/md/raid10.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
index 066c43154497..c6ae13374e74 100644
--- a/drivers/md/raid10.c
+++ b/drivers/md/raid10.c
@@ -4705,7 +4705,8 @@ static sector_t reshape_request(struct mddev *mddev, sector_t sector_nr,
 		 * on all the target devices.
 		 */
 		// FIXME
-		mempool_free(r10_bio, &conf->r10buf_pool);
+		put_buf(r10_bio);
+		lower_barrier(conf);
 		set_bit(MD_RECOVERY_INTR, &mddev->recovery);
 		return sectors_done;
 	}
-- 
2.43.0

