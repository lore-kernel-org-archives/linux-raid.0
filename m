Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184822;
	b=shfSGfpt8tMMWkRQBpzWlPadw4E3mN2tVYWXGqdIMdNCKqVm7vlmqstZ7Bnokfe8YJQb
	 dWu4KU6tWlwockOz8RbUxk9llkE1GZvNNfDchyd2yErJJNd/fjy3xj70rooDWbPUp0mxD
	 85ZSfU05f3a9skG2YZ11+vh+NqMnOStDtK0AFpvsmQzyKnIYv0orwyLQjiMSGkGL5vbiZ
	 lPpmloPIzwO3OSmYDX2HfLzY69BkGGhaHog7BaP7RUJ5OmEIsdPtTnOkmnQOlySKff8LM
	 R3Ma3PNoTWsfKtxXcd90rcaMGjF4ef9pUX1CRmUepc8jY5ChtA/pMXiZ2523zTrHYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
	b=oWdyHLNcH0XAMNnCP19dt/2ia3AdYNyD4V9RSqJHmd6Zczadi7eXSuH/V8GTd0NGlURe
	 7eXv6AwnxUYGo+Tz6Fd6tVtb2TwVh9Ruowma6F7d3UAcce2smmgK+t+Ud221/1DUhV0/0
	 6U8kVT94m1PU9wq9ZOhp8TwV9KmNscCkBBNuWhGknJp6vu758LxYmgsV1gfDK7pFAm2hW
	 FnV/VtK3aNmdho3k3g7V6hdzoQcRhtFADhrt0wLHmn0Z5BraSFgaWozHM66SEZpto9VV9
	 C+W91Ut8oATxkE8RHxqk3QZtIZ5Nmx5C1R9NsNr036Dg6pFHAbjH8pJ26g2mpEiay7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mdKkAG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41242606A322
	for <linux-raid@vger.kernel.org>; Wed,  2 Dec 2026 04:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41242606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mdKkAG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso17568048eec.1
        for <linux-raid@vger.kernel.org>; Tue, 01 Dec 2026 20:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184821; x=1796789621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
        b=r6mdKkAGWMPCPxu+02Xr60ViNaYjjZBsHSARQ44W1HRTOFcdrwRouoqwoa7Pbby3qz
         suOSBg1ygWWCXI2aJ8LuMS15Hox9sBBx+lwbRA/L/Ix8eB6ce98xDU4ohsjpymOVdJ/Y
         V7NKYr24y325QWIMgezebC7yr/jdI4UXky6zfmXAgSlL/aKp2m1Z9aAzkxY1plvAM6qr
         IGsVCO25V+Vgn8hURWQbRRY5tvKwfoPTo1fm5ZhCWubiGmOIq0VX88FR1q0nT8e4Qj+C
         g1bcFjBHpT5Vm+t5YG3aMaQnjktQ5/s4V+FOYiCW7ZWv9lBCb9gEOTIgPYACf2puWMQf
         nilw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184821; x=1796789621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HN/ZKcxS8yHC80flG1I8CcPCiPveH0/5l5RLh8p4Kk0=;
        b=WmJtXr6zqoHTaGD+NlZzoBHyZEuFDiiWig2uFXsUUnEVLKKSi+T9K96dhajhUCgo15
         5MGGuK4LIVB2wPJzIXtCM0htgWfdy6tmHfqCGEabFs72OjMIty6xeNwhrSjERISpuJ6U
         LPF5fvVi2bAPphol8dyCkqxVZOZ+kEz5xj085JkWCQhx4siBLD/LdQpsh0vCpsTB+sRl
         4wgqJ7a/HMfra1mi7+wa6OrMm6EUBDQ7N1JiUPtyvpF6Itp1q2ab+vc2s9fnjECaM0qr
         JQyq6Iw8PqUFLSNUMoyMINVvlGkcd8FqT2SyQgE7fVVDpravGnegr2HYFlQ0p7c6FqRI
         OW3g==
X-Forwarded-Encrypted: i=1; AL+hErHxhiUQzJ/xVVHzZ5Zc4MR45SfdYRx9vWVPTeqETwYLMY6+5YB2TZFlr6U9S/ZOs1NPW3ru/9RrGjaq@vger.kernel.org
X-Gm-Message-State: APuU4Z8rIdnKwpisOQ71w/n0YdBGhd4+wlJGagAwFWOFGtJ0xQkPzuy6
	ilQXpk2hZ8yIKDwWxNKudpMBlHE/3MU2h2oN9/x03ttE25R5w/j7mAdc
X-Gm-Gg: AZFdTZcmp9Q4NFPiz/Z0tpllKVQs01apTWB7FVhq6i6Ue6P2wOjq+EKMlRsT/1w6xgN
	7+QBlwqCFnTK44Dla0j1fbiW3TaXXmBS8V8Nsgldu0MhZ6St7jXT+1VU+LyF4/6VK4wUybxP8F2
	eOLBnZIvBn75BR+19iKPW/7uqUN4RvIR1LjTWBhwHFRElYM2a5tAMPMYdTiHivsBrEGdq6Qm4AB
	4aqoTyWoafzjqIKkY3sPDjO2B/VDtjmUERizh+/SdJ0KDfvzwVmwhzwMvfZVTXZICbv5HXgvp/h
	YtHZhMFHHBlT5zgy1UWi2nXb4Lqb0il3mH0yay0qpXflA2tPcX/urGhqoIgtjgcaRkp9hvH8MSM
	7TgR0plQcfTZz0o//DtX7PigmVs6I9VtHfXFIy9bwrgwkYrM6SIfLHpm2/xjMKPb5kJmmkSdsEz
	ovTFZ7PdJWKtwruz5TOqpqAlufwKs6au/za6TrGlDqGEd9gV+jY9hkuVwpecRasGxn0KfGqbziq
	hkd/Xm6/a+MnSvE6HFM1BZ2p4s2tas4PEcvv8UxylblkS0olJpOoCOM/pH28Ou7Z9KigcEMqLkV
	w2vAWIUX2Nl1ng3BX4IpQBkYi6z8Z+2vy1IZO5NcW5oo4iqwdqraxkbwAkFH6GSLmTXaLztCWg2
	Wjw200u3Oqj1Gu8oY6vxE5qByOTA=
X-Received: by 2002:a05:7301:7107:b0:386:b494:8642 with SMTP id 5a478bee46e88-386b494879amr28375754eec.13.1796184821420;
        Tue, 01 Dec 2026 20:13:41 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:4424:fefe:cb76:64c2])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm101373373eec.8.2026.12.01.20.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:13:40 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Subject: [PATCH v2] md: flush running sync_work in stop_sync_thread()
Date: Tue,  1 Dec 2026 23:13:27 -0500
Message-ID: <20261202041327.616-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
References: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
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

In md_start_sync() on the not_running path, MD_RECOVERY_RUNNING is
cleared before calling mddev_unlock(mddev). After mddev_unlock()
releases reconfig_mutex, both mddev_unlock() and the remainder of
md_start_sync() continue dereferencing mddev (e.g., mddev->thread,
mddev->sb_wait, __mddev_resume(), and mddev->sysfs_action).

Meanwhile, stop_sync_thread() fails to wait for a running
mddev->sync_work in two ways:
1. If MD_RECOVERY_RUNNING is already cleared, stop_sync_thread() returns
   immediately without flushing mddev->sync_work.
2. Even when MD_RECOVERY_RUNNING is still set, it checks
   work_pending(&mddev->sync_work), which returns false once a worker
   has dequeued and started executing md_start_sync().

Furthermore, while stop_sync_thread() drops reconfig_mutex to flush
mddev->sync_work, md_check_recovery() on a read-only array can re-queue
mddev->sync_work before reconfig_mutex is re-acquired.

Use work_busy(&mddev->sync_work) instead of work_pending(), flush
mddev->sync_work even when MD_RECOVERY_RUNNING is already cleared, and
re-check work_busy(&mddev->sync_work) and MD_RECOVERY_RUNNING (when
MD_RECOVERY_FROZEN is set) after re-acquiring reconfig_mutex, looping
back to retry if a new sync_work was queued while unlocked.

Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
Reported-by: syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=58beac388fb46ea52592
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
Changes since v1:
- Re-check work_busy(&mddev->sync_work) and MD_RECOVERY_RUNNING (when
  MD_RECOVERY_FROZEN is set) after re-acquiring reconfig_mutex and loop
  back to retry if mddev->sync_work was re-queued while unlocked.
 drivers/md/md.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..a05dbb0d2 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5199,10 +5199,16 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 {
 	int sync_seq = atomic_read(&mddev->sync_seq);
 
+retry:
 	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
-		if (!locked)
-			mddev_unlock(mddev);
-		return;
+		if (!work_busy(&mddev->sync_work)) {
+			if (!locked)
+				mddev_unlock(mddev);
+			return;
+		}
+		mddev_unlock(mddev);
+		flush_work(&mddev->sync_work);
+		goto relock;
 	}
 
 	mddev_unlock(mddev);
@@ -5213,7 +5219,7 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	 * never happen
 	 */
 	md_wakeup_thread_directly(&mddev->sync_thread);
-	if (work_pending(&mddev->sync_work))
+	if (work_busy(&mddev->sync_work))
 		flush_work(&mddev->sync_work);
 
 	wait_event(resync_wait,
@@ -5221,8 +5227,14 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 		   (!test_bit(MD_RECOVERY_FROZEN, &mddev->recovery) &&
 		    sync_seq != atomic_read(&mddev->sync_seq)));
 
-	if (locked)
+relock:
+	if (locked) {
 		mddev_lock_nointr(mddev);
+		if (work_busy(&mddev->sync_work) ||
+		    (test_bit(MD_RECOVERY_FROZEN, &mddev->recovery) &&
+		     test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)))
+			goto retry;
+	}
 }
 
 void md_idle_sync_thread(struct mddev *mddev)
-- 
2.56.1

