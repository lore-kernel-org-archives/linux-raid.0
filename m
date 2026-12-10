Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901249;
	b=Tbxot/jPV2QAOuwY1yYH8bdXyV9T2eRGqvQOr4dNNZV0sVEPTG0BrCT5+4OvHjOouGkS
	 1yjcXbm4NkCKv1Ed3q5GCdnL2xfsnm2nNUExqP6RqIDrWdoJq/L+xA71VRZU7zNFgrEyh
	 J9mrZJSnD0MsqoUzHku38klBzHyKTHEi2gRK11MXd2je3zMgTjYFgEyV9SWcvOaZr40Qr
	 a6RMJvqAwdusWl79PRLx8bH2mmf4RvYpRAi1sNiS/LN7C3+/IU4cL1tP4r1nXAZNOmee7
	 6+tO609NhRkC8kYI16XPutabs0sc0VBOGxnmXfmQFwxUeYLY0ECL4cKFwnlIVr8YkDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V4acWYJQ/8w6LdqH7NIM6KtKtS8rXMwrtZgR04j32HY=;
	b=PrGnaeBabOqIoOSVyZxDwPC/GdPgFBFzKb8+7hXjaDLIKeauuYm8XtClVFlVfyvJTjMf
	 z1033xKnugNyVygkfpG/ywjTa8pcqWpT4xb1Kx+QS3+lh2DrVuLbQA81a5DqDO4nBm8ML
	 y/g+b1ZmJJh2fQNupSv4nc7tXRtWcKStB1jNhAj0784kbaka+B/eUlMlW2P7DHFF5HOsp
	 X0Wfy4g+31SroDQpBcoSz1Nq6+28uuSMBBW8YuPBluK19XzzptmY8st6ZCQ1I7DgGkrzY
	 SfP0DNqCMr3kNsJq0FyzV56FTYMKxJEN1YNRRSbqIL7ffl0+1mThoMJt44Us2K1x9IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gr/4QJN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F15606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 11:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gr/4QJN/
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f037bc348dso16817165ad.0
        for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 03:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901249; cv=none;
        d=google.com; s=arc-20260327;
        b=QNw2J+VadAbjkmSxrm9/KfRrphF2uyxf3f5dJEQyp+jVt7Fg3V8Pep2aXdkL6nNZIR
         rRcjyhPKQlY9fsLrZiwK64wUWlO7dWA7eqBQw8xH/j8joacnH3HzKKSl6As6iGLnPiGT
         ibVCTmnl6sWtSLRuODvG87YK4iIT1KACCHZkWhxZKscKPNW9yMrhpl8AMHyax4F0gT6p
         Pcu8oZRfsxgf26ioLgTVVJ79uFshS4hiJqCH4mzYpybY1magojE4GiAtrTxwsgHFVzD8
         rNrnTuArlkwiLzcQPzwDeyzFvuDKEjJT3A/3b/Gk3V8ZPenhHdMuprIEqLlVYtP+1VHO
         JB5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=V4acWYJQ/8w6LdqH7NIM6KtKtS8rXMwrtZgR04j32HY=;
        fh=sBMB1G09trdjsqLxoEliFT+joHfCoELConJ8Pg3+g5g=;
        b=T7yhXhaKSv7mV+mS6Do8N58HHDiLrOJJs1cdINj9O4WjBX6oKtHy6/6MXmzSMgSD46
         LkyckJU8vNs7A9ZZviwr/jj5iXA+46Ywg3QFC84J1MwWCW7EV/i01F67/2OPevAADxjM
         xu2v+w5EJRXlyV4aftda/Mvm2vxX51BEuKH0IdnBxNunRRALRJPcySh73ZdZJ90o6x/7
         PUdHlrtdxs60s19WlNljvVPbF8c+MwlNgx4XjihQLve9Qm04A12xFq8G4abC5oVDCloR
         exDHigllj7EeNRrx9AiN1X90NhkyJpn6F9fPat1Dl9MxRwYpPRBAlXfvFqrgqiJu3vsF
         fXtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901249; x=1797506049; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4acWYJQ/8w6LdqH7NIM6KtKtS8rXMwrtZgR04j32HY=;
        b=gr/4QJN/ZGyTBidFZfZp/UPUHPdOkl2uiy7va4KaX16jxUuBpJHXgFCwQkk8BSr9ub
         aIWgibEIZyS9riT1BhL6PPPAv8ttlqAxhrqnmLK90WHM+a8wtRO/3PrHZs4AhVB/A6Bp
         arbakuA/cPNrFfqZAk1DTP++R65GH8N3VjvKre8Rk15pdAk0R6PU6EQ/yfzFdcAqazMx
         unLSNT5/RhaxlUdQua54mhxZPM/faioTOI53h8Uy3wvUsiomSgNWYH9PZuTJopfiTo4M
         C6Qtj46rGnX6ZPQmjSPp5dEtpvgh2otUNsG/i1PR7MNz1rhUUprZz5WPwtsFH+rkhCbc
         4sBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901249; x=1797506049;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V4acWYJQ/8w6LdqH7NIM6KtKtS8rXMwrtZgR04j32HY=;
        b=LuDdLRcZVAhHnBd0RnFtKLvpKckgbdVoGV0x1rZ44e9MeGDsoXn8RN2VLDOGW277MJ
         lyfVB3zLGzEm2xS6GYd3s/EwTqqFphJE/AmDC5EEL99el0lgRk+xQtypQYvhWjGyXLfx
         WCLXV2Xf9Y90Fp/K/zXvNHM9T56gVCB/ZLwPlQzWwXG5rIukbBXQJ0CW6xw5p57sxJK5
         MvgnCKj057f+kVa/994XRddbuxxG6/rG9BC1Qn+qVJ/IS26DZn0NDSVVgKndRChnWfb4
         bbqMT8aBL7JGDkl8c1cdOzabvTu2os6u93833xbbDNRw+Aut0R7yt7399R27qs1Pr9Sa
         GpwQ==
X-Forwarded-Encrypted: i=1; AL+hErH+XLvbQ70BVR3QFqzzWXatGo7JKTQR+MtrVkbfMDSwwsclcGVoP6a5scRXsHYLQjtankQLJvyndkli@vger.kernel.org
X-Gm-Message-State: AB4q+uHUwVsYi34vm42R/3A5IwwGQI/+WGg8Lu142QSPhKH+Nz/l0D6T
	Hq/tNwJW1Teq/EdtIm8n/5rbsit7hiKIfZjgtGiXtiZY/biDuehpqLgOV+IkFuhMNTzN1bnvMLo
	+m8e6AlVEiCPFe5W2rek/3OVc2qE3ozQ6l7WEIEY=
X-Gm-Gg: AZFdTZeVS2OZtmWzEpqUzlvx763r3bRihUPYXLpazSWGbFefT5cmhu66tDkNQdluTBy
	TgPzNBOHF+QKqjQx9tg9bX7poCU7TvMF4XIlpa1KSc1QCZgXSNUj1BfU1S8ZqXG8VeRAY9Djzbo
	N2k1kleigeIfK6Qqv1iYppPOZil7vdImEFL0TROcxzCRlOiwZvBD0Wj3zyBCpBX+Eqwpz2A5ygz
	cr6yxdlNts7vTnyVlQRjpAclV84i8iocQfxPu97dayoACNBmeJyqdSHjpF3p7GvGK/AXU34VZDR
	rLkmZ7m39o1IrlHcYkX6tJBfyxH8HR+ekRSRkHby0BGhOs3+ZVGo6M3Ecnlb45tEU/GExoVjNOK
	Ibkb7F4Cb7NVLfzmESi4uEJR3vh1oz5y9C23FA9lNR3KXAZBLEdxm1SyW5Vj1inF0ZQ18AH85ua
	I5a4t/pjRbgMIMPwkCzEcb8kDZY6RC
X-Received: by 2002:a17:903:1a67:b0:2f1:4cb0:78db with SMTP id
 d9443c01a7336-2f42c5559e9mr58499985ad.35.1796901248715; Thu, 10 Dec 2026
 03:14:08 -0800 (PST)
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
 <CAHce4T1TkiWU0WoT5drhWJxSNnRADKBaemQbNhGGgp79mSoqfg@mail.gmail.com>
In-Reply-To: <CAHce4T1TkiWU0WoT5drhWJxSNnRADKBaemQbNhGGgp79mSoqfg@mail.gmail.com>
From: Chris Taylor <chris.taylor.98@gmail.com>
Date: Thu, 10 Dec 2026 21:13:56 +1000
X-Gm-Features: Aa3M54qiB9sM2HEpoSRGDdTRJUajXqOCRa4IOjlRhV_MUH8W2MW6qSMsvG2X1OE
Message-ID: <CAHce4T2SmPdeop6spQXNnMZYO8gvkFZ_BrdQ32JvTNAX7wZDfA@mail.gmail.com>
Subject: [PATCH 1/2] md: use dedicated workqueue for mddev_delayed_delete
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>
Cc: Xiao Ni <xiao@kernel.org>, linux-raid@vger.kernel.org, 
	syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

md_alloc() runs from md_probe() under major_names_lock (acquired by
blk_probe_dev()) and calls flush_workqueue(md_misc_wq) to wait for any
pending mddev_delayed_delete() (del_work) to finish.

However, md_misc_wq also executes md_start_sync() (sync_work), which
acquires mddev->reconfig_mutex, while md_ioctl(ADD_NEW_DISK) holds
reconfig_mutex and calls md_import_device() -> bdev_file_open_by_dev()
-> blk_probe_dev() (major_names_lock). This forms a 3-way lock cycle:

  reconfig_mutex -> major_names_lock -> flush(md_misc_wq)
    -> sync_work -> reconfig_mutex

Move del_work onto a dedicated workqueue (md_del_wq) that never
acquires reconfig_mutex, and flush md_del_wq instead of md_misc_wq in
md_alloc().

Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
Reported-by: syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=13eb8132f7693fe21d7d
---
 drivers/md/md.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..5626dd1fa 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -86,14 +86,21 @@ static const struct kobj_type md_ktype;
 static DECLARE_WAIT_QUEUE_HEAD(resync_wait);

 /*
- * This workqueue is used for sync_work to register new sync_thread, and for
- * del_work to remove rdev, and for event_work that is only set by dm-raid.
+ * md_misc_wq is used for sync_work to register new sync_thread, and for
+ * event_work that is only set by dm-raid.
  *
  * Noted that sync_work will grab reconfig_mutex, hence never flush this
- * workqueue whith reconfig_mutex grabbed.
+ * workqueue with reconfig_mutex grabbed or from md_alloc() under
+ * major_names_lock.
  */
 static struct workqueue_struct *md_misc_wq;

+/*
+ * Dedicated workqueue for mddev_delayed_delete (del_work), which never
+ * acquires reconfig_mutex and can be safely flushed from md_alloc().
+ */
+static struct workqueue_struct *md_del_wq;
+
 static int remove_and_add_spares(struct mddev *mddev,
  struct md_rdev *this);
 static void mddev_detach(struct mddev *mddev);
@@ -665,7 +672,7 @@ static void __mddev_put(struct mddev *mddev)
  * Call queue_work inside the spinlock so that flush_workqueue() after
  * mddev_find will succeed in waiting for the work to be done.
  */
- queue_work(md_misc_wq, &mddev->del_work);
+ queue_work(md_del_wq, &mddev->del_work);
 }

 static void mddev_put_locked(struct mddev *mddev)
@@ -6350,7 +6357,7 @@ struct mddev *md_alloc(dev_t dev, char *name)
  * Wait for any previous instance of this device to be completely
  * removed (mddev_delayed_delete).
  */
- flush_workqueue(md_misc_wq);
+ flush_workqueue(md_del_wq);

  mutex_lock(&disks_mutex);
  mddev = mddev_alloc(dev);
@@ -10790,6 +10797,11 @@ static int __init md_init(void)
  md_misc_wq = alloc_workqueue("md_misc", WQ_PERCPU, 0);
  if (!md_misc_wq)
  goto err_misc_wq;
+ md_del_wq = alloc_workqueue("md_del", WQ_PERCPU, 0);
+ if (!md_del_wq) {
+ destroy_workqueue(md_misc_wq);
+ goto err_misc_wq;
+ }

  ret = __register_blkdev(MD_MAJOR, "md", md_probe);
  if (ret < 0)
@@ -10809,6 +10821,7 @@ static int __init md_init(void)
 err_mdp:
  unregister_blkdev(MD_MAJOR, "md");
 err_md:
+ destroy_workqueue(md_del_wq);
  destroy_workqueue(md_misc_wq);
 err_misc_wq:
  md_llbitmap_exit();
@@ -11118,6 +11131,7 @@ static __exit void md_exit(void)
  }
  spin_unlock(&all_mddevs_lock);

+ destroy_workqueue(md_del_wq);
  destroy_workqueue(md_misc_wq);
  md_bitmap_exit();
 }
--
2.47.3
