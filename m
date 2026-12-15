Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331041;
	b=nSlVWtYscTpmwaGDdu+jnmZHYRiwKYc/9o342Ba+s/6JlsGQJJrtDWEDezy/l21x14pZ
	 H+pawBUumJisfHSWQMqQcG1VvMlw/SlEeweKcW6a5yjmMwm13BElrNWUe0nu4FWHSn28E
	 fgfWUI8MVCWE3Jt27RV7MmVzvv+gq9+57iLZqBg4i9at8UOFyI0SKGUvp0NoXN0QnuMv3
	 sTfWqfTZKjmicfbiJ7xS+LUwpSt5BAu8GLqk+C6JAeavTCHSDz8vy6rtirmJFvqqJYvvr
	 g5DkSq95+oAQHx/xDEwtgZauGUWCYxUkb1blLYwabUUvFCUiB21rVH/VehW3QQ/GZJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=EOba3pMu5AsFZ6figHtyVhHuZNez9kzjUIESHJRzToA=;
	b=els7ERxcSGyDCLRGk5uh8aqshK3BPSIFAtbC7Jnydyu/v+RjndGakRQ9Z117q3xmkMpr
	 yaIGDh+YYhDXDu2+zD8l79LwAZN/+AHaouWxlB1JDwD5GzN77f5nL9yOypmmQ7xqFVcJE
	 XTjwWUkosMg4hhjLLIjbamRF9/nHEZ/Nb5+6bIdwwDdzez9E0vNhWLtUURPBYBCsgdcpQ
	 CObUz9e+WmBAdvBKrHeXCXWkrfNXi657qNrmvDTjw/nYh8KHvJ/a1bpGlH2OBBhH61nBp
	 4fp+7sHHVxe42TFaiZqj6HGUKddKpc3mcDFDAExqOdFp4ut5jjntZymyl4vHUY77OOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=McYqTUCp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31331606A31F
	for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 10:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31331606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=McYqTUCp
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso223341eec.1
        for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 02:37:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331040; cv=none;
        d=google.com; s=arc-20260327;
        b=S7RESG7dLFsMMAn7zbBMSM8VD8hxaS6ndei0nDHDqcKKRDYNvQkM1RCfAjprCIc2GH
         qE+FUCSbqju0yWLQoQIugLcx+oLHPEkYH3Q9WLht+xcgr/QBgFU2WwHYOkmDn+k3ljN+
         P1EmU/FmeUoPXrdb7b5CBC8paTQBJmhKu0RJI3gmB5q+9bO2Gsnx9UzmVd3cRkzTa4IT
         aRrhLfweCEJe+UiJ6Eze8LeKOz0Aajl2J2UEtrwD2hjrGTgxS6EtVRDCChsy9U3O0fef
         kq/ZiSFLIm/FavZe9N3ZrWP29xGZSlohBlVwqbr+aiD8Sy9vSbBR+H2uPAkPC32YdAi3
         d4fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=EOba3pMu5AsFZ6figHtyVhHuZNez9kzjUIESHJRzToA=;
        fh=/B0HWSLmvk0WT+PXo1k5NUQf6MbNN3AAIUNqLcLWOQk=;
        b=mx001/YCj60GucNf/rs9i92aVj1Uro2NaVn/Zgg7tdsMmHE+3zBAPDVt4GjxCKA9p/
         Y3dmWn6uHMhrsX92mbgaHFOm66qJ92W2tsZXt0V2HcCzHxSPi8tVSRhiMgjWV3u2aZS3
         qRhp/AmCGNWoxfkpGRGdEcxE7f2NMFFTSTA59elR40BBy93DpY5Pn5G3/ITerOY4UQlV
         iRI26a4QIjPsmyxcjm5ystEe1SH5U4+IY0WKzpbutBm/3tcabSmpwW9xyLkgxdOOQxi2
         eoz2omxQEHDLpo/8lFAkNTrEdUKOPMgDsK/DpfAzPEEA08riGbb1TCOoNSTve3ocyoNs
         oVNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331040; x=1797935840; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOba3pMu5AsFZ6figHtyVhHuZNez9kzjUIESHJRzToA=;
        b=McYqTUCp+A4PZt+Kr9ro6oROzGsI6Hu2PGDF43tSrmUu+IuwfZlw9nkTWe+M8eGtLK
         WETSjIXNG6Yyj5MROQYpkQ4jC8XFz6SE875x8x6iuBxfiD5rUTcS3z0s+hgrh1s1BVaq
         Mi+faiNRfJI8Fn3yJs+Vl5+8SoYDhtqijLZ6TQ12auihooCaFbB72A3wQTCnxNEblYj/
         1M9QEaaa5uI7S02HFNzPrN2gO3yJc/UZQ1xg2Pc6gViZy+xj/KubIl6obAIxMSLJQk60
         Y0E/sj1kwf2zciBSlB4JM96pvTzZ0UAGUVcW1fnh/G0a6br98KGBWbkRFyTUm01Lv8me
         770g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331040; x=1797935840;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EOba3pMu5AsFZ6figHtyVhHuZNez9kzjUIESHJRzToA=;
        b=hidS96RS4y17U/Q7gHfdeL+5BJV+7AyoBb/i8C/gD9mI2Ez/hEP++KRrMOnw/aqLny
         24+NpyFSUIsGF3gczmvjWn1DJyYT++n0LzO8Fa/8pj8kh+JAlDJSNP/fmbycczoOMwen
         4wmvwGOv7RX430C2/RT+janZhxSDE/ERkhRSae948Lf8PGU3+G4v+caU0DW3M7DefGhI
         Ml1MSdBlZ1inG+ngkF9wtwM6T4W5UT4XRtuSwqidC4vYiLOJf0oTQBE6JtfHq9Ejofdu
         fQ7Mj6Oc+Z5LPXm7Xhaqr/Z8j6kKL87TTfZ4RBG5qZk/y0NzpgWhoWzz5zId2vA6U7KE
         YcFw==
X-Forwarded-Encrypted: i=1; AL+hErE1/JNCtf0VsmYTmB+s6S07xL4eO55g54S/MPKMi39OuoVobyAHjrHUMCIOgvUAOEvVNb58zzXFdxjc@vger.kernel.org
X-Gm-Message-State: AB4q+uH3MVL6x84A/mNzBZySS71xgVv8HDiUZbUBngese02vTkxM1prc
	hfeYb2WrYT4JVzYG3iUSzv147Zd/rccVFgbdfcrl8Yh5oYqiDWfvWx8YRcK+pc0/z7eNL+5gJ+g
	i57q1EGm+Kj3Z1I/yOsYrJP4OsuKjVcA=
X-Gm-Gg: AZFdTZe3Tbw47GjIR6jxGVTPt7o3R2nv1eTi9iuCEmyQAT7WnN9zt1wqCmHkT6okKI5
	3NPGAw0GoBuiiCsuYtTHqlnTE0fNKPNq8/QtLDEHFEbH+ZORZGHKwxbpK8bOWHpWzc9CZnpZV8K
	oVHPrHyWsp90sCxqztSL1xu0y6qaNjjz3C8+uewkH0IjD+89kR05upXxWPTE7UzWF0fZG6I8s3C
	oslCoM0PqNTpoAmDwiqXwwSS5VLpxnxD4YNS4PGWSHiojJfy8fhPVBqRtnLfhSQtB1LhtCbETfY
	tX0lSbzcG/uXbimXtRKpQAjn8sG4+NUfcsRyMNo4tO8NbYmu+DGlB/xUHr7wr5p00eTZ47vUKks
	7WrTslITQrhsu8gBFsVySexozPgKEHxZ7pv3hBXMeaEpXwQX2P+7qBgNM
X-Received: by 2002:a05:7300:430c:b0:376:a6d7:8f6f with SMTP id
 5a478bee46e88-38a40aa9886mr2573292eec.17.1797331039979; Tue, 15 Dec 2026
 02:37:19 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Xiangpeng Wang <oos086914@gmail.com>
Date: Tue, 15 Dec 2026 18:37:06 +0800
X-Gm-Features: Aa3M54rhVFRRAGUyx8BCFXMDaeJ3lyVse_fkQzsNM9nmfteTWIaxUM2WSm-OT-g
Message-ID: <CAN-7FDFhrv=Pg9FfwJ8C8jEqfQaAqeJyJryjoN+_6+M+AzkpcA@mail.gmail.com>
Subject: [BUG] md/raid5: abort reshape on unrecoverable bad blocks in handle_failed_reshape()
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
	linux-raid@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Dear maintainers,

I would like to report and propose a fix for a silent data corruption and
collateral data loss issue in MD RAID5 online reshape when multiple member
disks have overlapping bad blocks on the same stripe.

This MD RAID5 issue reproduces on Linux 7.4.0-rc7-next-20261214 (18bc3012f24c).
It can be triggered with a reproducer, which can be accessed at:

https://drive.google.com/drive/folders/17mPjznyommFyo6h5VKuSXxz7n_Csh7AY

The bug unfolds in three steps:

1. An array with all members In_sync (degraded == 0) can still hold bad block
   records on two disks for the same stripe. In the reproducer, disk A records
   a bad block on a write error. Later, disk B fails and is rebuilt;
during recovery,
   handle_failed_sync() propagates that bad block record to disk B.

2. When reshape processes this source stripe, analyse_stripe() reports
   s.failed > conf->max_degraded, and handle_stripe() invokes
   handle_failed_reshape(). However, handle_failed_reshape() assumes a
   disk has already been marked Faulty (setting MD_RECOVERY_INTR).
   On an In_sync array, it signals no error and simply calls md_done_sync(),
   which allows md_do_sync() to silently skip the stripe and continue.

3. Reshape finishes without updating bad block sector addresses: Because
   MD_RECOVERY_INTR is never set, end_reshape() proceeds to call
   md_finish_reshape(). This switches rdev->data_offset to
rdev->new_data_offset,
   while leaving rdev->badblocks unchanged at the old physical sector addresses.

Once the reshape completes, logical data and physical bad blocks are
misaligned. The skipped unrecoverable region now maps to unwritten
healthy sectors, so O_DIRECT reads silently return stale data
instead of -EIO. Furthermore, healthy logical regions that shift onto
the old physical bad blocks on two disks now fail with -EIO.

Code flow summary:

1. Source stripe failure detection (STRIPE_EXPAND_SOURCE):
   handle_stripe()
   -> analyse_stripe()
      -> rdev_has_badblock() -> is_badblock() -> badblocks_check()
   (Clears R5_Insync on two slots; s.failed == 2 > conf->max_degraded
   while mddev->degraded == 0.)

2. Silent stripe skip (STRIPE_EXPANDING):
   handle_stripe()
   -> handle_failed_reshape()
      -> md_done_sync()
   (Clears STRIPE_EXPAND_* flags without calling md_sync_error(), unlike
   handle_failed_sync().)

3. Reshape completion without updating rdev->badblocks:
   md_do_sync()
   -> raid5_sync_request()
      -> end_reshape()          [!test_bit(MD_RECOVERY_INTR, ...)]
         -> md_finish_reshape() [rdev->data_offset = rdev->new_data_offset]

Note that raid5_start_reshape() also only checks has_failed(conf) and
does not inspect existing rdev->badblocks entries.

Sector mapping example from the reproducer (64 KiB chunk, left-symmetric,
3 -> 4 disks, data_offset 2048 -> 1536 sectors, badblocks=[2048, len=8]
on loop0 and loop1):

Before reshape (3 disks, 2 data disks, data_offset=2048):
- Logical   0 KiB (disk_sec=0)   -> physical sector 2048 (bad on 2 disks)
  => pread() returns -EIO (expected)
- Logical 768 KiB (disk_sec=768) -> physical sector 2816 (healthy, 0x11)
  => pread() returns 0x11 (expected)

After reshape (4 disks, 3 data disks, data_offset=1536, badblocks=2048):
- Logical   0 KiB (disk_sec=0)   -> physical sector 1536 (unwritten)
  => pread() silently returns 0x00 instead of -EIO
- Logical 768 KiB (disk_sec=512) -> physical sector 2048 (stale badblock)
  => pread() fails with -EIO on healthy data

Proposed fix:
1. In handle_failed_reshape(), call md_sync_error(conf->mddev) so
   MD_RECOVERY_INTR is set and the reshape aborts.
2. In raid5_start_reshape(), reject starting a reshape if any member
   device has recorded bad blocks.

I'm still getting familiar with the MD code and may be
missing some details. Any guidance would be appreciated.

Best regards,
Xiangpeng Wang
