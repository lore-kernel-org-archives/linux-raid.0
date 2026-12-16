Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418152;
	b=vbMr1VYyD9kAIxQ6/M7yXHoDNx09ef/mWMN16yZz8MlGFaR6zTvJU+uwQteVws5nk1oe
	 xXRl3z6ZO9TTjmaMVXRR67hgZPm1jSQ6FhOW9ntYVoWYi8TS1kWmqABWL7IqyZdmiV9S0
	 uAW/UefJHIFC79xoZxRuh1GccgHhrsC1623kMFdAOhPOLi9/JLsBirSMmEYce6s3Ix1y4
	 9pMu4yWGEjVrC8lrrLcyl5WSd6+tfD52uyDgNMPX4XJRECxNbrnLNEy8WzLsJJs/Q1FJ0
	 EOcmE3Y3JBH/u6RF8q6ym+yUPWLV98Gi14JFmTleclZTqwn2BqAva1+47lALZDrtCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
	b=QovVblgip7KXq66CPW2ktg5dug3reBnNbl75GmOAhdSSUnH9277YvcYp0UZbMJ0L7TnW
	 hsJjYLdgxsxY0v7cBE/LkfJbt9ZeZzd/d+StAjGoelqY6WfG0VYZXdS6HkVbI6kqzERFo
	 D58Drisr+LtgV7QkYJprdFrv8FQxkkxhNpjJPX/dVkr0ts78Limj1NxzUVKGdCLH4fl/7
	 7i0PU+tnmNYhLDwuNooHgLeaof71ivnKd2Lhl6whJTkYc54KG0CnaqKMNv1N/MXbywL6z
	 hXsk03XvHzlV8MVqvUP3TsZZ+iaKDKiG8q0aaY81KnLP34Hl5M0sZFyPF+3P4ZrL8Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iX3+gOuR;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDD0606A322
	for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 10:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDD0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=iX3+gOuR
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4e4b1b79cbcso100493f8f.3
        for <linux-raid@vger.kernel.org>; Wed, 16 Dec 2026 02:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797418149; x=1798022949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
        b=iX3+gOuRuZcbI2qcg5SOx9AaM46+50xhHkDUz9L1l9cQdLcUnqzycFiKx8bR4qpgOf
         SZR4hSaD8wBJmZVBg5iBr9sc6IVyaKzUF/DIIJmfgK7r3pltyzvUwYHPqAP4O0XGY53n
         KOV4KMrTJr3LmtTtJ7QTA1li/8LHC8Nu6GTEjYB/cOE/vDOE3T+k9798ImuHxCrJnfbA
         vSOiRJU/GB4Hm9mWaALKN8vyUdPMuGyuRryvgXs24CxIrpG3hkRqPTfU1ioFodYnPZuS
         dMEWxZ95Evf+4a8aMDfeQjVTxIQM9g2UROTHff7uc6IeK7tibxzmoCmL2bReBQMxBPe+
         akmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418149; x=1798022949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vXJ/unxkwMP1H21nrlB2JTZ4IBCOh1yAwPP23oBMu8=;
        b=XnD+vbPhjeuqyT9cGkfBXcFSQl6psUF65fhRg6yDtiejDrt4CT2Tcsh/SwUZbRDgFV
         tJXQL3oZBwMfUS8c6vU0QnVdWaIvvYFbj6cAveag9Dv/w8cxPfk5K8eBYAoL0fyDyfft
         otpbUPXe+MValB1rOmRtNzTjpyaxjbbWe1iuPxOSHP0u37pg5CxaC1c10bke1wZ4AK16
         mWmvVUPPgC07HfPBt1gVlVgKcgf5mWvWED8l6SltOPFxNDXSYKPIlDbcXf8cRwjkUb9E
         315Edsq7mc56w6hWFsk9RwNRQcKXaemvecF17EhaIj/YSddP1KZUhBxN5Qk+VJ9Jfqfw
         kjyQ==
X-Forwarded-Encrypted: i=1; AL+hErH7MpbbftOrikmq5P8hNp3JNWkhDUt+3ue4AwrE7m+gThMCOOn9mS0q2TMmanX3wwvtuOdl+jz2X3Eb@vger.kernel.org
X-Gm-Message-State: AB4q+uHR76P7U1KZjtTBlco4+xFzaDjyXq5pDEuL9JKFPtudoO2laHmX
	hhGAT7t7sCPHEJlSx89PQQijokmqfktYcMihKVdEMvA2/vn8ubcvLuIY4kms9r8wLTE=
X-Gm-Gg: AZFdTZdvSlUEZXpCfj0uW7UNF+Iy6QmorKm5GdRZpPcrPv4LXawS6styJKVG9xMKBhf
	kTfFDmMjpn5gHdoR+YbzMZnv5yWow+1LlMcZjHuXMiT2JxWmuxmH3EBeZ1H4v+vN/VOmJ8KTVRn
	0WiMBzCwbVcnmSwpS1QETA9odag/kLzYEMWRIOtaCXKYxqsPQ5780JATZg5JPLSqAp3Q4y0SK8g
	abNOomaaJQ/qfQ48+bQIfhpfGamZ0lq6kZ+O406xoXuXOELoYbPaNjyzLT/yMsCG1AUpaCaAMDV
	/OzXqpQt+/RMob+kZlhm4joVNu6iBCd/rRByRmz10j6S/arNOs75Znb1SaCc4/kUe34iVAvKe6f
	4W1HBSWehfXBetassdJJfpF8SXxqEjOsWI7ofQ545VxNo+GJiXXDYChDIeX7aBbDEaIOJInjG/D
	adUvXFndCzLtw1OGKT8sOeiAxrLr5fvTXDKko0uKQ4RKhH1Y/ss+3W8IvgMZXIwppQI0wBEnjLi
	glfVp99stlbXkFE7Ne0QVFzVFzyUGOpme4yMvsohPN3+luxhyjCQLXyFWWAx3j1dWq1p7O8IV49
	vzgr0CLU+050BInEa7XVNfMfM1Ja1qpxMAMYJjXzkCChl8Zs8W/e32tz9OW0TMxANhJCJoR2rtD
	6ZEUuZFwRtPxHowX4CoU=
X-Received: by 2002:a05:6000:420c:b0:4e8:dadb:3c27 with SMTP id ffacd0b85a97d-4ea5c13b893mr4086925f8f.5.1797418149442;
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
Received: from jwang-ThinkPad-T14-Gen-6.fkb.profitbricks.net ([212.227.34.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6f2sm4743854f8f.27.2026.12.16.02.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:49:09 -0800 (PST)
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
Subject: [PATCH v5 0/2] block, md: suspend md around queue limits updates
Date: Wed, 16 Dec 2026 11:49:06 +0100
Message-ID: <20261216104908.609655-1-jinpu.wang@ionos.com>
X-Mailer: git-send-email 2.53.0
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

Writing to a queue limits attribute of an md array while a spare is
being re-added deadlocks the array.  Since commit c99f66e4084a ("block:
fix queue freeze vs limits lock order in sysfs store methods") the sysfs
store holds q->limits_lock across blk_mq_freeze_queue().  A bio parked in
md_handle_request() while the array is suspended still holds a
q_usage_counter reference, so that freeze never completes, while the
suspender waits for reconfig_mutex held by md_start_sync(), which waits
for q->limits_lock.

Following Yu Kuai's suggestion, let a bio based disk suspend itself
instead of freezing its queue:

 - Patch 1 adds optional ->suspend() and ->resume() to
   block_device_operations.  queue_attr_store() and the integrity
   flag_store() call ->suspend() before taking q->limits_lock, commit the
   limits without a freeze, then call ->resume().
 - Patch 2 implements them for md with mddev_suspend() and
   mddev_resume().

Known limitation: md_submit_bio() reads the limits in
bio_split_to_limits() before taking active_io, so a bio already there
when the suspend completes can see a mix of old and new limits.
mddev_update_io_opt() has the same window.

Changes since v4:
 - Annotate blk_disk_commit_limits() with __releases(), fixing the
   -Wthread-safety-analysis warnings reported by Sashiko and the kernel
   test robot.
 - Rebased on v7.4-rc1+ (linus/master d74658b96e25); resolved a context
   conflict in blkdev.h with the new ->init_dma_buf_io_ctx() op.

v4: https://lore.kernel.org/linux-raid/ (v4 0/2, 2026-11-12)
v3: https://lore.kernel.org/linux-raid/20261102154847.198472-1-jinpu.wang@ionos.com/
v2: https://lore.kernel.org/linux-raid/e2c36f31-d198-40a7-a18d-156e1fd6fbb2@fygo.io/
v1: https://lore.kernel.org/linux-raid/20260909063029.GC29874@lst.de/T/#t


Jack Wang (2):
  block: suspend bio based disks around queue limits updates
  md: suspend the array instead of freezing the queue for limits updates

 block/blk-integrity.c  | 10 ++++++++--
 block/blk-sysfs.c      | 19 +++++++++++++------
 block/blk.h            | 21 +++++++++++++++++++++
 drivers/md/md.c        | 12 ++++++++++++
 include/linux/blkdev.h |  7 +++++++
 5 files changed, 61 insertions(+), 8 deletions(-)

-- 
2.53.0

