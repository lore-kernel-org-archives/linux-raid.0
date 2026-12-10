Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901162;
	b=dS17F/5uD2R+x1IlO0K62sZ4sLf0cIkZwcYqLY/0+jrJzEC7A3UwpBA0DN7ERwckxqh0
	 enFokXEZJf0PsfzFrPXQTBDI0mswBo52gWjipSFTyX6SLqQZxVs5VTcE0OOlUYcp/dZcG
	 pUSRcg0m0RKJ1G/YsfuDp8jahL3V1GNx9hl34hEIh7gWpzXHwL6VSrbnEQ0OLnuZSgqrT
	 xgHkGpCLI9jVCl2EoHsqh/xtRGnkuuHKlnY81B8k0Mm/x6lNCQ66wTQu1UnAve1NIWxp9
	 +n8p7d+Ff4Vh+pyzH2BHL/hNk4zaPs0HF69MUmz5ScbFfQ2ztE7xlPVCMChViYOg2Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qBgqqka7tgXDHpEIwPwV1BGn3fHP7vR7/QmPbdesE6o=;
	b=U08att5bYwkP7cfpiZgmSoK2RxslTTDENhV3YYxgj/7bYQXIyKWHQFIZr0NGdyW6tqOm
	 jrmpwXnyhJdo0wtU5BwhtLKEB9ErILorPmkUfco1bBtHb/1W9EvK0y6SC3VryKAGEx44j
	 bjx5GH8t/fAio3egRjIK15idN4hcywTO36YGAVwDHSEVxwCcdqIpNz48cpq7kuHcx1ZCR
	 mp3cQdyElqsDdryncOhIEO2ePGmMTMRkX+H6rqh9GUzGT+O/XcBWbdRzYz34L9DC7a8bV
	 HUPekTT2eiVNOoSqFjkWDYvfNHD8QjEHf+TpvHUneF6LrEc9ejo7hEx/MWWD9wAZiow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7igiUjz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2FB606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 11:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7igiUjz
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1a4443407so10440665ad.3
        for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 03:12:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901162; cv=none;
        d=google.com; s=arc-20260327;
        b=A4H61WxF2731drNMuYMM+QIcL5NbphK0ywub3ayKQSmpf1RALYAFeBTFBjBGY3+37K
         0F0F39L4h2KArxcltz6JbZB8ziFJBatCnK6QLae8k9V/g3nHTy8ww4aw2vECqIeE3dmI
         MA4uNAK74p4e8QCjwEeBO6lx3NVDdZF3YMFzDR5p55DYeRHwFBUAI7O5PsbzBJhsYsG0
         gy1GqUxTRLeAot5Wvt3Ilqkwbv7Wvl4tKnoMa/udeO+u2U2bgb6ReIru/B4a6w3PXUEE
         ccgshvcAQ6WGgugUXs15UwXxrK1W7bKIkIBopchvuPygMqCO4up1FY0rU1HcuqHLPsZP
         SzTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qBgqqka7tgXDHpEIwPwV1BGn3fHP7vR7/QmPbdesE6o=;
        fh=R2qpgcpuMmhFkYMylqZkQpJ71T/G72d4N2YseS1kw/g=;
        b=VPLk9m0jPBS8D08b5X8dS8LTtPg4hpWr6sC2+DwJO0EapDOlK3ncJQGFXDZ1Bx0Sld
         vFIsRBQXx9OJv3AA7dWTXBueDMjhFb9WCXmtXokaZ9NGaStoAwrZFOsBGTEmSCjiJUbF
         MQG0BWF7h4a5tKHzt9JAhMjpiz8FvwCOJ/GDX1V89n0FAeHThdkWxwPk9zEH/Qjeyfe1
         WxMKZ6iTt3W/ghoX3wPXsNmjwuH08vL3PA1uAG9xZSqHUV4zzlzD/QVQPzzVELsdHLA7
         pwIO64LMJlux5b6F5cPWZP8u27XhAdiMuAab7HuwtBp/rZfPsIgrPZYdLu5lriT6pQZw
         Yeqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901162; x=1797505962; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBgqqka7tgXDHpEIwPwV1BGn3fHP7vR7/QmPbdesE6o=;
        b=y7igiUjzYKoJFY/0HYHkBIhhsiaaQvjRT6GnqVfUpQdOvw94LoX4QNWW8GtWpw4v4m
         uUoQggtqf8uXwechaaR88oq+ygZeHGxzCu3eCt5iu0PSP9ke4rBA+RwmP3/5XZPAUiXv
         IsYxbnYkAFOKcAbFm9BcnT/LklzmHCFD5vv/pwugiJtFAywIhhzTNnq6lSsdaDc/om0h
         VSiIbYj9kxBJf+T7NqJZxp135x1l0YZvM7i9m9NwuZW02QMxHX2aYiKNUL5CrE10Aonr
         N0rxcsWjF8U5DV3TP4spX1OHsK/FjzzeCCm8sZ3KPmRbWLwMHWiwu/5J1bry9WmBEHjl
         ZuhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901162; x=1797505962;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qBgqqka7tgXDHpEIwPwV1BGn3fHP7vR7/QmPbdesE6o=;
        b=t5obXBpEE+thJHPvtFygS/b6hFA2PxX3gbRU1ymtc9bSWlFd9P9wRQZPBYpku0LJob
         Td2ojCs1V00azF73eRY4eaYkMUhOG177A5EkcCMSvNFkJoVNaRNPhkts0hxhl04Pq6iX
         77gfox0dlrjdG2XptQdyDwP7iueHA9GG1P4FbHZopMOdfhXrG4SXxotRfq1Sif8LLSU/
         dHbLDJW51+5+Bacme/rkMHbqeHEzcPmYW4ulkZDMCsgdpP26312c5f2dAW/q7F6031en
         +QHMYLFnPUAdbF961ViptB2rXeOaOBHBRuiez2IcgskmNa2LzKiG+Zlvff4AtmumH1kA
         E5Vg==
X-Forwarded-Encrypted: i=1; AL+hErFb2DfQodIL21lFqoL3aCfsmSnRQQHVnRae2Rw4RT+LcDgyoY0FlYqKYrI9mt7DoKPLaueXuOMMW5FQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG4XqNFbVIu0L/RrdWxdD8sQFpybTIsn+aVOO/RzHY9omb+pGg8
	rF8xLznRx7v6LdLZRoTUWbb3U9J2C85dVePLWF/y5Lz5gZ8qF/EKQMaHy0np6HIE1NgLiP12dbl
	LVX6I2KSO2TTigWd5Ikiit34aWWHtWDo=
X-Gm-Gg: AZFdTZc9GeY6RjPiKrKvNtlUx5s7FGo3chL7GDgIR4vTRtNDXSc9R3L83FcJquEoMK0
	MHGceyuTYyaOsg/cnsXsuhRodV0378SNizXfX/go/HW3gughhzznx5qCdPbgYqDFudHF8Qtnsmp
	abaBoM0ILNfckd+jv2gqaIeg9H7opzIT4SRwcUrQMZm/k14g4XXKFfatvbnzGcHKxSXCBNXs6a4
	IoZSQElWwm4e3xPdFzPg0nrNfygedsOLiMKuMHl8+L/+3JvKtF9XntWOYZv86kKXqe1tQ6wcUS6
	wOSuIL5a8SOsm21TIBbM7kWlaKliTbP/o9Kiw212v8geqTf8KtgqNlyfjwoL/wvuQi16n5L3qyw
	mBt/dbbSrlFgTIawLgZJCDQSZpKgCgiSDddEre0T3nsZy6+0/5mbjB1VaGy1SPRxOmtJwiCp9qZ
	i1w/p7xbwCxQ1WumZnM5an1OyuEMlI
X-Received: by 2002:a17:902:e5cb:b0:2f1:ac49:7e28 with SMTP id
 d9443c01a7336-2f42c58ce40mr60504305ad.43.1796901161811; Thu, 10 Dec 2026
 03:12:41 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHce4T3V_TfLxCe6zVoBLkqO8TvNgyQzPz7x1kg5NYYJ+2q=HA@mail.gmail.com>
In-Reply-To: <CAHce4T3V_TfLxCe6zVoBLkqO8TvNgyQzPz7x1kg5NYYJ+2q=HA@mail.gmail.com>
From: Chris Taylor <chris.taylor.98@gmail.com>
Date: Thu, 10 Dec 2026 21:12:30 +1000
X-Gm-Features: Aa3M54o8pB9ELGofqAmWzAbIAiWutlo6Pb-vMPKKD5Ucx12QdYUlngbpKF6NcgI
Message-ID: <CAHce4T2hMLcyE772+Dt5j1bO8YW7axj=EeGBF2ELMocG-+8vUQ@mail.gmail.com>
Subject: [PATCH 0/2] md: fix lockdep deadlocks between md_alloc() and reconfig_mutex
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>
Cc: Xiao Ni <xiao@kernel.org>, linux-raid@vger.kernel.org, 
	syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

This 2-patch series resolves the syzbot-reported circular locking
dependency involving md_alloc(), md_misc_wq (md_start_sync),
major_names_lock, and mddev->reconfig_mutex:

  https://syzkaller.appspot.com/bug?extid=13eb8132f7693fe21d7d

Patch 1/2 moves mddev_delayed_delete (del_work) onto a dedicated
md_del_wq so md_alloc() no longer flushes sync_work (md_start_sync)
while holding major_names_lock.

Patch 2/2 replaces mddev_lock_nointr(mddev) around add_disk() and
kobject_add() in md_alloc() with a completion (mddev->kobj_ready),
resolving the second lockdep cycle (major_names_lock -> disks_mutex ->
reconfig_mutex) exposed once Patch 1/2 is applied.

Verification:
- Built on Linux 7.4.0-rc6 (commit 07aa4b02b) with CONFIG_PROVE_LOCKING=y,
  CONFIG_MD=y, CONFIG_MD_RAID1=y, CONFIG_BLK_DEV_RAM=y.
- Unpatched kernel reproduces the lockdep circular locking warning in
  QEMU (~7.1s).
- Patch 1/2 alone still triggers the second lockdep cycle through
  disks_mutex -> reconfig_mutex (~7.4s).
- Patches 1/2 + 2/2 pass both a deterministic 3-edge md_ioctl/RAID1
  reproducer and a 30s soak of syzbot's C reproducer with 0 lockdep
  warnings and 0 build warnings.
- Note: dm-raid runtime testing was not performed; mddev_init() marks
  kobj_ready completed so dm-raid paths that bypass md_alloc() do not
  block.

Tooling disclosure (Documentation/process/generated-content.rst):
- An AI coding assistant (Google Antigravity) assisted with lockdep
  trace analysis, drafting the patches and QEMU reproducer, and
  formatting the changelogs. All patches were compiled, booted, and
  verified under QEMU with CONFIG_PROVE_LOCKING=y, and reviewed by
  the submitter before adding Signed-off-by.

  drivers/md/md.c | 39 +++++++++++++++++++++++++++++----------
  drivers/md/md.h |  1 +
  2 files changed, 30 insertions(+), 10 deletions(-)
