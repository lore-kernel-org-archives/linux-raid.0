Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880094;
	b=gnAAjkkRL0Y6eqvV4fqPiDZOFVb+ebuxuITAnhwHyYEeHL1F0Lz5LxJ82sq8LSXxdeMP
	 O5orVMlbqEEzwMQ0wZTomoJWJy26GOprwNVcu5JYNbmEM2ZVO90uSzESAgXF2RUL3IR42
	 VA/z4ZlCcp4i3ei5OTv4xN+kiM90ttBzzG/i8upBl7B1d8Mi1kXSfxRhwXGC0hdFQXITv
	 MsTh2C1/2aj+/wZYEBW2t93W5BYTH0Mm2QbsNw4xUXsaTlOGzKYgz8MVNgpPQqSgdgrld
	 1knaqrT27IBSCfPDaoDdntV/QqhHrzhVpuAV20CVEaz3VrNxDTI7t5HtEDigj5F05ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B83+mzg4LwJMYtIDyeTSYEkZFRewttNCKO8m7FpwhnU=;
	b=Y81MIeciacghqaSawmWILwORzQRZ4EZu0tnfJGgsXTu4F/cOqOZkZIhxFYl2qE+ZBupL
	 h8szXa4gCLUo7BPsEEcqDu8Kd5mktTAb9/BD/MXzFULJmPVrmEXGysB9z1ZoKF0+xTtlu
	 NOEz1ssi0msfNAu2WbBmk7iZnv5bFTIh0VjDNLUlVz2bMMl5crNThzSqqm3Rbzzs0kRyC
	 n/7wJH2zkRo2qkvTLP8UgHx/nI2F9g5pd2jA0ylmXdjGpdY30XaSeFwLLrvB4eO4jRx3M
	 ADFcU9D1/8EcgDgGt08B0hfOeWQGrUOtusGXgCrhZ9Mlyp1XZ/PkYUkmK+HZrqENdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qn2eUuAf;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207C1606A31F
	for <linux-raid@vger.kernel.org>; Sat,  2 Jan 2027 08:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qn2eUuAf
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so510696eec.1
        for <linux-raid@vger.kernel.org>; Sat, 02 Jan 2027 00:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798880093; x=1799484893; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B83+mzg4LwJMYtIDyeTSYEkZFRewttNCKO8m7FpwhnU=;
        b=Qn2eUuAfUP8rOeNvjUfQ5SWEBjGE5cnqXugzUYwZK56ivcL0Bdp+r5i1/S72jKUc4a
         W/3eda2AcV+A1vLlzrblTIclsZ86PtCpbQ1ZBw6/vxtXDuuPvbNyqyDn2pG9m2YfBapK
         9bGj8T8/IcN+6522FkjxdKV3k8yRJFhyOlr0ggBcYtpfcNcIziGtNgsN1fKSbhGt4mJN
         SrxxiaQNCNSCKF9nuGncLSRgB7rmcSlFHP4JgsXAlhEZmpfnFGj5GccehseuWfrautzh
         kXdUkDdHPIiH5E1iG0t/r6t4i+44/o1mUNv26sVy69hG5KnkSzaELAwjJxVx33amQjFV
         MIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798880093; x=1799484893;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B83+mzg4LwJMYtIDyeTSYEkZFRewttNCKO8m7FpwhnU=;
        b=pOZPc4S7JmJfT3Jie89TglqF39T8yWK6y9jByeo+JZwtvrtWCM65lPjV5dFCfKeZby
         tIjUwvBEhIAf9yXDi/twMxSfy0JgdevI41/8HUG3XGUZ3Azne+HsVyDjinktHktEr2d+
         ZmH8yuvloCUvIoS4ye3Cpi1SxYltoYcXwUazElx1j3MdEjcWs4OgezcunzGFDd7yDBZx
         UUnsilB6AaJ/dbLb9tWOMIz31/z8kfLBiOCUY9Yl2Ys9l8TKNXwkhfsooVmHn/QQt3Ta
         +Ay12f8pq5WM/Yj5Rls/UhsfxhHc9q8FS9A6k0S++0633pMh6gVV089HyQX3UkyRTgN+
         sMdg==
X-Forwarded-Encrypted: i=1; AL+hErFPH+UdPNhshoT75jblChX9OH+8+33xm8bxPgIUEaxlRxsCDNDVLXH186jKcfc0snAxdbxJyk+RVCvY@vger.kernel.org
X-Gm-Message-State: AB4q+uGvp1aPe7zZ/+GzWCnclnS8G0fhLrJItl1bSSJw4QVoZhoNXHoo
	BfjorH9t/uM9+KNFAtO4SA2kXe4H0t5GDEO4THmfu+akuTEnLcq9D1U5
X-Gm-Gg: AZFdTZc++ixmqdsZukWVHlKiyKewYmGaQPQu+Lotuo89hHQcliFHgtyF0DiQYfZUlNk
	GjOu/F/pRv3bvwio7pG7LGlJlDZCGtaxFRbBtB4w502SwvwscV/gMRit9Gg4nI522xi8Ca97nTU
	+sXaE+RPJUtB0qj1XXMMKEyscu7RzRj04fvRyg7AfyamVKMiNQxyiKxJ24EgdhSYVRe6S8HA0ut
	m9Vid4z+63PBkKQKHfD6cmL9n4RuEI+nZIVmfnig3J53v7c1FjgSMf3TvQaO5UeqA2s+hJlJbXr
	6h24uyW81F24GFxFBXKH/faV/suylbf3WQlZOV4DkLKqJj0lWY7uStk1XKnHbOK+/ED2sjzhaZL
	mwdvt/lwJgllN6pRC0FeqOL2+GIImyn5QOf9YqjATNSJNHKmptzNuhcrXqRL82DCSXbId82OKDf
	GZiPDGEMtX2uRLhgnzveYGE5J+KJ5vAh8MtEKHmm9wAKJHdo3CLXDspwu4DH8DjRpTIUjP0whhR
	XJPxN8KnfSaNpTtV+llrujJQ6+fVHPzR9FDrt7LiJjUHQofUem9hS7KJN0WjnC/8LRrna4IJLGE
	gozxE3e61h/EtR91wNogxdK4KrzSq2dNcE0h9P36gAI5zVsLvJitxB4jMqI=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr50215232eec.12.1798880093166;
        Sat, 02 Jan 2027 00:54:53 -0800 (PST)
Received: from [192.168.1.199] ([167.179.65.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm53716034eec.5.2027.01.02.00.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:54:52 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] md/raid1: reject reshape while recovery is running
Date: Sat, 02 Jan 2027 08:54:43 -0000
Message-ID: <179888008305.13276.1007385877179502969@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

layout_store() and chunk_size_store() invoke mddev->pers->check_reshape()
without checking whether a sync or recovery thread is active, unlike
update_raid_disks() and raid10_check_reshape().  In raid1_reshape(),
freeze_array() can return while raid1d is still processing queued sync
r1bios because reschedule_retry() increments conf->nr_queued for sync
bios, allowing raid1_reshape() to free conf->mirrors and r1bio_pool
concurrently with process_checks() and sync_request_write() in raid1d,
causing a slab-use-after-free.

Reject raid1_reshape() with -EBUSY when MD_RECOVERY_RUNNING or
MD_RESYNCING_REMOTE is set.  Since md_reap_sync_thread() runs under
mddev_lock() only after all sync r1bios complete via md_done_sync(),
this prevents freeing conf->mirrors while raid1d still uses it.

Fixes: 50ac168a6e0a ("md: merge reconfig and check_reshape methods.")
Reported-by: syzbot+cca8e7b69dbd337f4e89@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/16173f25-110d-4055-b76c-e8f00b9aef3c@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KASAN slab-use-after-free in QEMU x86_64 with the syzbot
C reproducer, writing the fix and changelog, and verifying the patch
before and after the change.

 drivers/md/raid1.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/md/raid1.c b/drivers/md/raid1.c
index 894efb50c..a8c31c5ee 100644
--- a/drivers/md/raid1.c
+++ b/drivers/md/raid1.c
@@ -3313,6 +3313,10 @@ static int raid1_reshape(struct mddev *mddev)
 		return -EINVAL;
 	}
 
+	if (test_bit(MD_RECOVERY_RUNNING, &mddev->recovery) ||
+	    test_bit(MD_RESYNCING_REMOTE, &mddev->recovery))
+		return -EBUSY;
+
 	if (!mddev_is_clustered(mddev))
 		md_allow_write(mddev);
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

