Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091461;
	b=BjyQGFVWdJYJyiLTxvb1kjsHcjYQ7459aNF5RFe063d1dPtmZGHuP+1JVVZvpswjXCKS
	 7aAx/oBrjZKUoz6hVkDLScMpL+mipBINZWmzZdu8A385wNNCOeAcyVPOuT9fimGoj3oAR
	 fW18x1yAY5nKWKwRfs3c4e429qNHw1c/cF8ZQ36Hqj9O7gkXd+9FWGeXqeTtJlWCbWzcj
	 uUUFSYe0aRQbAwwvxdAJ+LFobOI0g/cIRFFJwRjG1qcp5RNLyK6SjTi4lRNafzmfeSDXj
	 rLq8GBw6PZvp268fOvMpPhhCfyKqoeR39njt8Su7LKwnx4mCKsPV5mMzzmHQOiTWbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091461;
	h=DMARC-Filter:DKIM-Signature:From:Date:Message-Id:
	 Content-Transfer-Encoding:Content-Type:To:X-Original-From:X-Mailer:
	 Mime-Version:Subject:X-Lms-Return-Path:Cc;
	bh=0Y/QW99pnewx8vw+p268su1S4bc7g+cFECBw71Xruds=;
	b=j94I6lHgPMXYZx8dNIa8bTBzQj4byqPbHyeqE0QqyV6v4W7S3116XxRkL0izOO1BQjdU
	 pOwMmLIQzbqxvcdhKl3G1AKAlaZbq5ZukIsqcrVoE8oMocUNZRpG0d8gjp2ipKmOWt/Ev
	 vnjvLgzmPqVfM6p7w7vA2h0o/1+mn0qgdzWMymCQf14qNBxUkkDSblJfyGdefwd9V2SA+
	 Am21aaxY4NeZeNw0YBo5ZtqioDlfMjNtEHIS/AbUA1WO0E8ShlqZL4rek14VVp8DCliKK
	 h0PpW5lI9iimTJHzq+DjdeL2INMxMhBzZfrTX2cPEcfigLsV16ApI3NOW9nmAhSBNUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WUcGXRTY;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1D7606A32A
	for <linux-raid@vger.kernel.org>; Tue,  1 Dec 2026 02:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1D7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WUcGXRTY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796091453; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=0Y/QW99pnewx8vw+p268su1S4bc7g+cFECBw71Xruds=;
 b=WUcGXRTYAaYQ1slROBDDZYKFqV7JSGDz0+N37nECksqhxlkVEMC6VKNyvLsa79dgxKEpg4
 QbS1nCieWFSCiKxducAeGinNK+o1W0taZxq0dv6Lrd6EDEz2xHQ4OpevBQVfHbJW21oZ9I
 FWNV8o183jayXARheGU09yTxYOsKV82Cb+jUsh4ICpuWI2WECFca0iBH6czS0aZhOgnRjb
 g6DtYFpWfWFtFtcuG+myJuw82pYvag2vTQcKWUVz1DDzr7/nbQ1TSTpqVdSE6H4VaXLHPh
 CDDsycuU8euotSiOnnmzT6WUt6FaPBHtKazhGmDu/Su6fFxACGvsDx/dBGuNMw==
From: "Fengnan Chang" <changfengnan@bytedance.com>
Date: Tue,  1 Dec 2026 02:17:15 +0000
Message-Id: <20261201021717.135003-1-changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
To: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH 0/2] md/raid0: support I/O polling
X-Lms-Return-Path: <lba+26b0e2e3a+9414ab+vger.kernel.org+changfengnan@bytedance.com>
Cc: <linux-raid@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>

This series adds bio polling (REQ_POLLED / io_uring IOPOLL) support to
MD RAID0 and enables the per-cpu bio cache for MD I/O clones.

Patch 1 implements ->poll_bio for MD and enables it for RAID0. A read
or write that fits within one chunk maps to a single member clone; the
original bio's cookie serializes md_poll_bio() with clone completion, so
the clone is never freed while it is being polled. Splits, preflushes,
dm-raid I/O and clone allocations that would need the bioset reserve
fall back to interrupt completion. BLK_FEAT_POLL is stacked from the
members, so polling is only advertised when every member supports it.

Patch 2 enables BIOSET_PERCPU_CACHE on io_clone_set, as fs_bio_set and
DM already do.

Testing on v7.4-rc4:
- checkpatch --strict clean, W=1 clean for md.c/raid0.c, built-in and
  modular (CONFIG_BLK_DEV_MD=m, CONFIG_MD_RAID0=m, CONFIG_DM_RAID=m)
  builds for each patch.
- null_blk/dm: single-chunk IOPOLL with data verification and ftrace
  checks, cross-chunk IRQ fallback, mixed poll/non-poll members
  (array does not advertise polling, IOPOLL gets -EOPNOTSUPP),
  concurrent IOPOLL+IRQ, dm-linear over RAID0, dm-raid fallback,
  RAID0 over RAID0, RAID0 over dm-linear, raid0 -> raid10 -> raid0
  takeover under IOPOLL load, 20 build/IO/stop cycles.
- 2-NVMe RAID0 (Samsung PM1743, 64 KiB chunk, nvme.poll_queues=2):
  queue routing checked with nvme_setup_cmd tracing; member data queue
  interrupts drop to 0 with IOPOLL.

4 KiB random direct io_uring, 1 thread pinned to 1 CPU, median of 3
runs, whole series, IRQ -> IOPOLL:

  randread  QD1:     16,768 ->    17,178 IOPS (+2.4%),  p99  66.0 ->  65.3 us
  randread  QD64:   610,085 ->   825,083 IOPS (+35.2%), p99 146.4 -> 142.3 us
  randread  QD128:  828,321 -> 1,195,359 IOPS (+44.3%), p99 222.2 -> 199.7 us
  randwrite QD1:    115,081 ->   137,347 IOPS (+19.3%), p99   9.9 ->   8.5 us
  randwrite QD64:   561,470 ->   869,556 IOPS (+54.9%), p99 113.2 ->  88.6 us
  randwrite QD128:  756,321 -> 1,225,247 IOPS (+62.0%), p99 171.0 -> 132.1 us

Fengnan Chang (2):
  md/raid0: support I/O polling
  md: use a per-cpu cache for I/O clones

 drivers/md/md.c    | 84 ++++++++++++++++++++++++++++++++++++++++++++--
 drivers/md/md.h    |  3 ++
 drivers/md/raid0.c |  6 +++-
 3 files changed, 89 insertions(+), 4 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.39.5
