Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114520;
	b=S45u9fqaSXF6CbsaFSSQN8cQsulLGg+o8uc/JBJRgaAdmmpx4D8Vg/8Mu218tKffMrkI
	 WivKZAEn6hW40J8yy+d9Z/Lh8/F3gJJHlVsIrlf+XQSDqwb1/LO+K7CvZiQ5AJ7qjo2lv
	 Bistk1QRNxHinOHSaNIloCHVAeNt3aW/wrgH8jHMjeUX6TOqwXnmKTP+btKh1tU/u5d6Y
	 01OpBADiz7BMNTLm8QKZ+Ed1hKP/jBuATnQfuAf9goOtl+pv2QJjlwcwMPMpwB6OJ+/eo
	 NTVYv0SoW2ZsW0DrRsh3N+GOlsD1LlJ3QpHxx1PorvrJaEQl8IAMScsso+a2/yBba6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
	b=LtPbfXz2beanTvinH+Dg5Y0hdMZ1bUAVeKhCL6On4eXugPxO0XMSQc9lqMnPsIxr1o0y
	 IoHsKfyKB851wEhiJ7cvbU4jaNmTkTF+ZonqXrbfsd+0wUqZPgIKUVBiVnRB+kwb0APw6
	 DlFrj8uxWtfUMyhubar3LnC57k9j2qSiLpwdaxxfYa/9ixVae0WxVc19p1gSKop1vJWu+
	 06OqhKYMjy5xW8pVVi4p7qXgevkFjKZLzZvmeSyNr0pp88+/FaZBOTJ4rivs+VfAq8vyZ
	 PTNRUGRHwhkxjbFNWVLIR3B5Gd+jQKxblY3PY8cSU7ZUIjz4rNj1/5kiftlV6FUoBVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj3MPB+e;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1D0606A325
	for <linux-raid@vger.kernel.org>; Tue,  1 Dec 2026 08:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1D0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj3MPB+e
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3ae93a86008so5735102a91.0
        for <linux-raid@vger.kernel.org>; Tue, 01 Dec 2026 00:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114519; x=1796719319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
        b=yj3MPB+eFoMhr+G8ysLFN12rmSePrb8cHbS9ipc951zsd8HpQp2emgMmpsQJQLvWhl
         X6KgIPeTmf8JqeUybQSl4g3WItVZ53W5ODooTIdbgX7yuoAaRIKDboEK9DmeFT7QgYH0
         LY1RJY4PMmGc8zbe8mfFEgSGsXQG14VWbV51cvlOvP+x7TVG28vUjECrVnwF8pfui4dT
         ioHFgzggPd7C/OmrWCD7qTZrp/atUxqlcfFBXc3BGytRpiieRzSObnyOIvGpjBZu1q4E
         Lbo19mjOGsQErj9qfXciBrTsuqHmY+WR4XcRU0CeQXp/maC7gSWzWDtH2oE5ewvO55Ic
         raug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114519; x=1796719319;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dmr7LXtUH6IcDLr8ne3xxpOmftKO50mrJUwN890aO6s=;
        b=zY0L0dhkypQtckCRM9KJlPKZmCJge68QL+cqGa9MkD4PkAfltLhLzMMEHP6uHhOrad
         DjkOBNaOm94ZREEQjmzCRCTffhauApNj3RJ6Z8uXjYxp1d4tmGFy7VY0DH4+vl00nWVx
         V94HLN2lMJzMHQULcXvL2mpuYu4nbhJKX27Dl7i3Zxyq81MpqJfcUifJ6TOPDpVj69Zb
         sZjTdktxj/AuOIFKjOD7aFRv8oyglUhJUD0sXgb+cGT8pyuv5MT9zcBodvXsxax0p2eB
         KI5IJ+BnRcjm550JAQ6oUhNi/WMwFtik0yPzHYZRHQljMbRVyNhYf7NOn3j9cxDcKNHh
         JgNA==
X-Forwarded-Encrypted: i=1; AL+hErHcQRmgRYDQtXoLBaFDi7xQtScc4A0yK7tFfaazasAC4a91U6kIDbjiBmxOQ+cUo3eFsjUS9HXGb23S@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hl9swNTRG0FDnifV63oDNY9S9HgE+9CZgoGnPxT/EHnpNw8s/
	uJcSbLPO14BKR0RdFRNL9DDA7rCflfiu5yrPnCX2ADkHh8mDYqHRzsyn
X-Gm-Gg: AZFdTZcfZ1COXagI0l3iM/30LQWht2COzIzl7hRUAfH7LkeCB0N2XIAEiX9nXYydzaU
	NZIrT5zDckQXPyAUhfM5VYFl2qRRfacY/vWYSvhMj8UCbiv6QAMsEsXN/KKE4qv+G02KBOXoZpO
	pk+3XOLhghRVBKqt/LkzxxvuWlvhBTeGLJxXElJ0rWThJ8RL+wDYGn37loJX2oCAKjtZaN6sPns
	wmj+iud7RGIlEWs0hFaDkTpdhWW503YA5uhzdTqNLLbFP2GG3jxFPaRL1Y6rxZYKD5jlb89n7At
	blxgCxL5hzVo2ZQeGGq3kt+jctgxEsim7DIoLvueo76u3ki2um1mirITaakuTEVUCQu/53PZ3Di
	wlI6WU+MCJFa1z2KfeBxTpfUQRaM53e5dHOFOCiIdasngQUcsNF975VTHlhUYqgLUBRycz1njhI
	CmRstS4nbQhAujY6ge5+iUjhc9+5KXdLDpxW7+rCO4c6TwHnQIRxGz/yi7sYzypuEkf3KLNtioQ
	3O1ePO/ujrkqaGHOj4Xwh8EL4ab44VcitPWCWJw7DAd4ALNC9hJjxLi3EuyKUaiQBMwNn6edcJg
	gjKVJHueo/hPlzBq1JrPUJCdi3dbyrnCOIyU/ob6sTQ5Ug==
X-Received: by 2002:a17:90a:d2cf:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b41c9e46b9mr37296131a91.26.1796114519342;
        Tue, 01 Dec 2026 00:41:59 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:294a:adcf:603c:1c4d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm59369428a91.17.2026.12.01.00.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:41:58 -0800 (PST)
From: Thanh Nguyen <thanhnguyxntester@gmail.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Thanh Nguyen <thanhnguyxntester@gmail.com>,
	syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Subject: [PATCH] md: flush running sync_work in stop_sync_thread()
Date: Tue,  1 Dec 2026 03:41:49 -0500
Message-ID: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

As a result, do_md_stop() can finish stopping and cleaning the array and
allow mddev_put() -> mddev_delayed_delete() -> mddev_free() to kfree()
mddev while md_start_sync() is still executing inside mddev_unlock(),
causing a slab-use-after-free.

Use work_busy(&mddev->sync_work) instead of work_pending(), and also
flush mddev->sync_work when MD_RECOVERY_RUNNING is already cleared so
stop_sync_thread() does not return while md_start_sync() is still
running.

Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
Reported-by: syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=58beac388fb46ea52592
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyxntester@gmail.com>
---
 drivers/md/md.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 03e35386a..81c6318d1 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5200,8 +5200,14 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	int sync_seq = atomic_read(&mddev->sync_seq);
 
 	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
-		if (!locked)
+		if (work_busy(&mddev->sync_work)) {
 			mddev_unlock(mddev);
+			flush_work(&mddev->sync_work);
+			if (locked)
+				mddev_lock_nointr(mddev);
+		} else if (!locked) {
+			mddev_unlock(mddev);
+		}
 		return;
 	}
 
@@ -5213,7 +5219,7 @@ static void stop_sync_thread(struct mddev *mddev, bool locked)
 	 * never happen
 	 */
 	md_wakeup_thread_directly(&mddev->sync_thread);
-	if (work_pending(&mddev->sync_work))
+	if (work_busy(&mddev->sync_work))
 		flush_work(&mddev->sync_work);
 
 	wait_event(resync_wait,
-- 
2.56.1

