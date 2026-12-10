Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901298;
	b=f7Z+SjNAa3lGTs05UbiUoeWqfLB3nr9+eVj1zuJ9jE+wwXSBNVMrwZHprWZeJvpWDTWE
	 b6XFLRjjfhX2T/5PrCRDl44sX922poYMjB6ASHIwHA9eK83L11SyylZBxzMG1xLgJ3L+a
	 aF8yHu6lgBQlDibJYsrRbMPufIoRZyuR1NofpPkv7TBQcpwSagvSDEl0Ys2w2CmKZ4jhW
	 fmeyQ9Z0Ay0qJlXv0xlSFQxhfd56JeK7isQV/exmghT+Ukz+6Bf3AfdP5wJOlMcePAJug
	 unFIJOJ5BJ3EbnOzUATb048SjFeodPNwN5NinIjRKyjn+7yK7KA9mqinm9RJJvkKREw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cFbIQxU8QERIdxz8Ks02N4MdbHkLdSRU+jiMnhXWIqU=;
	b=Xnn1oyJ/z8R6cJafj3uxFd1ncxYD7/9rZS3x3Pk/UGhk2U1TPcAHc4QDA0TIyvcbq49X
	 oHcJUBCfQGn4KCDMYgS8zZ/2y0bEng3/ORy+IGxMdY5lGZ/DXfhcbCFzZ66LdJdDRmM2E
	 pC0DqLaCAH4yu6yxy+396Ku7XuyHNvRdV7UHXUxRR36A04GGPgHAgNyDLjwSZZ3pmzboX
	 cvyoqxFLiC59pYkTtrnXuJQwyHhOpwDQzS9OaNPomFkIR1EUjeL+sQpmUw8M/rYvxt8kB
	 dLftDcgb1aDfgdiwJxNAtLYQGl03b64GVapmB5ve+Zoku91wlxDMQPXKoPZxn0q6sjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGn0OLuI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7547606A31A
	for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 11:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7547606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGn0OLuI
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso526525a91.1
        for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 03:14:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901297; cv=none;
        d=google.com; s=arc-20260327;
        b=mPJdB4gpWz6CsSXgsHZ/JFDVLNJVHTCUYwySU7M4IPl2LezZ8f5AvFP/ZuTCuvqjZs
         PNFfnsUZt/yIiloQ5pFPobYCJizdEkjr1PSg3GY47EZUMNGRxV2+z3uEUDATaxMYE3eS
         pkEFAciKwI0F7dNHW72UrEGcfHDZsIyhAqDpulGNWfGGUSXFOxrThcQKLA/t6RYBsC7x
         LlmzCISi9RuY4RihRVFiAh4k3AGpRSuPt1nPq62zbicl28pmHfu5GPYBhfohj3opP1md
         OmFfx+b3krJmZQccwpmvhe9Uaevsv/A0MxAdouq0MF+o/F7k2RosatHcTZCwIZA70gQi
         uY9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cFbIQxU8QERIdxz8Ks02N4MdbHkLdSRU+jiMnhXWIqU=;
        fh=VN4NVj28qy1x4RSMxTZObT0122keS3I9yQRpvZd3neE=;
        b=YZqkQm94Bvi//jFCRN4e8Xve6TrqJCXjxIfZVZ0B+0VvMxJeM9ogltWVejn9AEapBG
         yccTXo77QOhAVu7c+kYUofJZ/7EoyIuN+3vhR5NY2us8MBtPvmVUmOO+AQwQQM4wdRVq
         4JuIN2EJk8rg+q7a2RWabwRrLFPWuR4HG8HM0/GasrDegU+ay0uKKkCZ4uVRhaHcNSYq
         6YNTyl4oSl85l3DqsulUGVGXEpGd3sk1YOo7ohq26d5Fh/9uYq5e4UAN7VzHSL2xRM0x
         xb09e3WArgter2Z1DNbC9RtPqUrOQQND5R7bJwlINb5/Zj7hwLp+GWJRWNlnPDGrdIav
         FVMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901297; x=1797506097; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cFbIQxU8QERIdxz8Ks02N4MdbHkLdSRU+jiMnhXWIqU=;
        b=RGn0OLuIwu70+pVqyb2lJHz3fCbpjcgp6IzV5b5Qw8+uefO+/FYihpudWDyJR6jx1c
         Ek5aROYZiooFwODclxdbeuZ4fXbMfuX+wc0tFEYAm2wEG6V3PShy+sAE56MdScVJt9AD
         bs4YM1/X+z+Vh4ZidobQbqMYOJyFkODEjtitrIOHHAK3Fyhw8syx2OllrXfdqBM/p4va
         bsmbvyxaL2eMC18TWjiXBYqoGNjEWquWHSkzvs1hkp3wxcjH4Yn+KPaA1+5b1jtQCXJr
         /rFgnaG0f8erg9ViZ4xFIViOkwBgKFoDBAL/1ACodw3NQLNl6i1uSScncNakNGN8ItYN
         AybA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901297; x=1797506097;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cFbIQxU8QERIdxz8Ks02N4MdbHkLdSRU+jiMnhXWIqU=;
        b=qtZ0BimW30zfg0HwwJZEGBJIX9Uk/xLF+s10N16RYxCWCNlq3o/Dro1fiKbXdfNvw5
         7bSD3pE93iOXoXBS+PMzU5BNBgPjM6XvwUKN4qbgWFZlhzJV9mjhDyHZl4Sparrlvds/
         3cXNK0pUZ3BJdvF4T/h4Uoaio+PNYvX0MZFFvxCSpPsiaNzTOBmg4++fc06zv9/yZ9YU
         aBHgq+96TkUwQeFi5pwYki0h85rDpZuSDnIhe7t66h1QD1M3NS/uaUwVKjyNPLfnd4UU
         r40ckMeXuvphhlDAaxdET1CDlx/iGMlO7ca+jVxiuq2wqUHwqDEW+nGI7LbyuR/1MThu
         R+yA==
X-Forwarded-Encrypted: i=1; AL+hErExHnUczbmm8DXovYuhqWtinSEK7E9ce+aZjUkK7txqPff8l3GTpfWxrbRMmxOrforcVEwg2C3HvyTE@vger.kernel.org
X-Gm-Message-State: AB4q+uGDNHdHQUvaneDkVlyTmzfWtGQL5UvxVr0qmR3/79mdDnDvoNeC
	u0dCafbAw8QD1UDDm6wGe+u+GewQ2+o6BqY/ZII74H5syPmuiTaXYtH6D9s4tU8XNTHBrBNSQYI
	+pQTWry2YEBh5BRevSXw+6KMCYpsotRCFslyWQO4=
X-Gm-Gg: AZFdTZctOO2a1duFLMAhuN8BltLpejTNTyRWHr6HtwzdCtp6CyCg3BDG1qXb33BD/wo
	hVPnesQJGBGt1GXALA10qXqLVx6ZCgdbS/RyMut+cYthNjqxYQP5uDss1JmI9UjZs7w7GYwOOZ7
	Jnpus10b5n6tGikyOHTRl8xsTFfoxxxbrl9X+Nam3eLxIY7j2H+xsPRaq7LXX63yyRQLYldiuYh
	kKW8RKwuo9uvcf7v0HKIoj8jwMQvZpsr+/5G+MdwpfBx0FzLsvcJNK0pn7vRBKrJ5c7hObeHwkx
	cETer2lnMX2JMUGClCzO47E8JdWl1BJcacEUB5g6Kdj2dhhNH60n69Jr/FvMQF1wUTa39VqYHpm
	vazF5SXkG5p2vk4xK5ZwVc09knvH/CdMaSQj70O5Qgn9v+UQAsRWw+J2Qc4B+rpFshmpTmA9FPY
	/2E5IFzjKlyUyfEtBOlU+2xgPhH+jY
X-Received: by 2002:a17:90b:2d0d:b0:3b3:b414:9aaf with SMTP id
 98e67ed59e1d1-3b89cfde295mr1469796a91.27.1796901296867; Thu, 10 Dec 2026
 03:14:56 -0800 (PST)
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
 <CAHce4T0jFcEd0vn=YkKkYFOrkdhz4H3gD2Y1+QBEO4s-nM=kvA@mail.gmail.com>
In-Reply-To: <CAHce4T0jFcEd0vn=YkKkYFOrkdhz4H3gD2Y1+QBEO4s-nM=kvA@mail.gmail.com>
From: Chris Taylor <chris.taylor.98@gmail.com>
Date: Thu, 10 Dec 2026 21:14:45 +1000
X-Gm-Features: Aa3M54rQ5Jztd-XybZAHMsuMkNwl4uqpu3mF1Dim41DnhmQ1samZ_wWtDoVg61g
Message-ID: <CAHce4T3SfB6sfU14Z4p_QYPuo81WKRJBEVHhefNKF9kdK9FGhg@mail.gmail.com>
Subject: [PATCH 2/2] md: replace reconfig_mutex with completion in md_alloc()
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, Li Nan <magiclinan@didiglobal.com>
Cc: Xiao Ni <xiao@kernel.org>, linux-raid@vger.kernel.org, 
	syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

After moving del_work off md_misc_wq, testing with CONFIG_PROVE_LOCKING
exposes a second lockdep cycle through md_alloc():

  reconfig_mutex -> major_names_lock -> disks_mutex -> reconfig_mutex

md_alloc() runs under major_names_lock (from blk_probe_dev()) and
acquires disks_mutex followed by mddev_lock_nointr(mddev) around
add_disk() and kobject_add() solely to keep early md_ioctl() callers
from observing an uninitialized mddev->kobj. Meanwhile,
md_ioctl(ADD_NEW_DISK) holds reconfig_mutex while calling
md_import_device() -> bdev_file_open_by_dev() -> blk_probe_dev()
(major_names_lock).

Replace the reconfig_mutex acquisition in md_alloc() with a completion
(mddev->kobj_ready):
- Initialize and mark it completed in mddev_init() so callers that
  bypass md_alloc() (such as dm-raid) never block.
- Reinitialize it right before add_disk() in md_alloc() and call
  complete_all() on both the add_disk() error path and after
  kobject_add().
- Wait interruptibly on mddev->kobj_ready in md_ioctl() before
  acquiring reconfig_mutex.

Fixes: d1472ca2ca5d ("md: don't hand out the array before md_alloc()
has added mddev->kobj")
Reported-by: syzbot+13eb8132f7693fe21d7d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=13eb8132f7693fe21d7d
---
 drivers/md/md.c | 15 ++++++++++-----
 drivers/md/md.h |  1 +
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 5626dd1fa..a37fe613a 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -816,6 +816,8 @@ int mddev_init(struct mddev *mddev)

  INIT_WORK(&mddev->sync_work, md_start_sync);
  INIT_WORK(&mddev->del_work, mddev_delayed_delete);
+ init_completion(&mddev->kobj_ready);
+ complete_all(&mddev->kobj_ready);

  return 0;

@@ -6414,19 +6416,20 @@ struct mddev *md_alloc(dev_t dev, char *name)

  /*
  * add_disk() makes the array openable before mddev->kobj exists.
- * Hold reconfig_mutex until kobject_add() is done so that ioctls
- * issued in between wait instead of using an uninitialised kobj.
+ * Use kobj_ready instead of reconfig_mutex so ioctls issued in
+ * between wait without introducing a major_names_lock ->
+ * disks_mutex -> reconfig_mutex lock ordering inversion.
  */
- mddev_lock_nointr(mddev);
+ reinit_completion(&mddev->kobj_ready);
  error = add_disk(disk);
  if (error) {
- mddev_unlock(mddev);
+ complete_all(&mddev->kobj_ready);
  goto out_put_disk;
  }

  kobject_init(&mddev->kobj, &md_ktype);
  error = kobject_add(&mddev->kobj, &disk_to_dev(disk)->kobj, "%s", "md");
- mddev_unlock(mddev);
+ complete_all(&mddev->kobj_ready);
  if (error) {
  /*
  * The disk is already live at this point.  Clear the hold flag
@@ -8429,6 +8432,8 @@ static int md_ioctl(struct block_device *bdev,
blk_mode_t mode,
  if (!md_is_rdwr(mddev))
  flush_work(&mddev->sync_work);

+ if (wait_for_completion_interruptible(&mddev->kobj_ready))
+ return -ERESTARTSYS;
  suspend = md_ioctl_need_suspend(cmd);
  err = suspend ? mddev_suspend_and_lock(mddev) : mddev_lock(mddev);
  if (err) {
diff --git a/drivers/md/md.h b/drivers/md/md.h
index 6440da292..4052f1ff7 100644
--- a/drivers/md/md.h
+++ b/drivers/md/md.h
@@ -425,6 +425,7 @@ struct mddev {
  struct gendisk *dm_gendisk; /* dm-raid gendisk */

  struct kobject kobj;
+ struct completion kobj_ready;
  int hold_active;
 #define UNTIL_IOCTL 1
 #define UNTIL_STOP 2
--
2.47.3
