Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921923;
	b=drxnSOdnO6C/m4+6mm99an7cCSnGVtzAHY7ss7BO7ot0RlUKKkDbHdQHx5ytyNeBLG+D
	 h0XE1h25C9acxHXYtE4z/gJFV4k3/W7ARWx2bQD8AUi6efrVxcrmvgUpUNMz70KyeMcub
	 mokJD9dZrDzzG+uyNQFLyxId/lBvLVGPS1RAToUJwVb2VV1UjAProLDc7MoYJZvauYbNn
	 VXBgHLWGCjMwt20XMOrDXeYNCQUFglDrqTZV4p3dea/S6+LlqCtvbQQ2rKYTJmwQA+1AG
	 x4UKtI4niCygIOMSvZ1X/ZPo8w3cj2B/9jNJKaQZfoIQ/GHlB5uGz92xgEUHgIwuEvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921923;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8KUyE9S26U+KfWfOTGmhvXmWBQq/fbb6wU1Zaly3w58=;
	b=AmwhFWWsRjbAkhYU8B5JfFwrGbkMtn9NtG3YpGoBhSLWavv1Lu6bXD0EXZ5Nkg7tAz22
	 S/6Cm6j/8myvc8ppG+VUy4O1ZlvQT2fETwPB5BkqEqvYWRcrv1M0H+R8YDZJonNSdkZT2
	 rt9RnxTq/YuXNorvaEpKJSteDbMzM0Bypsj34Z7MBzPoqhzGp8wZpNhGRVaPfj8U+rlyc
	 Yl47gjx29POiW31uJP5jtPyH063JaF4eS3jmcAiKCTwTuCx8HQ9VwnTY26h032+7AyYuu
	 3UsVD+tXG52BbnMp9/awCA+eloAnq7i3A15axrPJpMWY/PekG3BUTIOfGlv1o6kovsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aOz9B3Ni;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443F8606A334
	for <linux-raid@vger.kernel.org>; Tue, 22 Dec 2026 06:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aOz9B3Ni
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797921914; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=8KUyE9S26U+KfWfOTGmhvXmWBQq/fbb6wU1Zaly3w58=;
	b=aOz9B3NiI9w3IbUjg+iymlBPB0Xt2fBiDC1OGeAFnhB884JB4zPK5ykDzAfVUorSS2RZ+tnONEC81IG8b1Jofud802qngjh2VaA3ckchepfalKRyul8WJYrZh5NO9MZiLDgS+t69EzDHJYRMudX2gLupHwhIYNDBeBv+JVsiVNs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R961e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=yunye.zhao@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XI2sl3a_1797921913;
Received: from j66c13357.sqa.eu95.tbsite.net(mailfrom:yunye.zhao@linux.alibaba.com fp:SMTPD_---0XI2sl3a_1797921913 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 14:45:13 +0800
From: Yunye Zhao <yunye.zhao@linux.alibaba.com>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	linux-raid@vger.kernel.org
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Yunye Zhao <yunye.zhao@linux.alibaba.com>
Subject: [PATCH] md/raid5: fix native md soft lockup on interrupted reshape
Date: Tue, 22 Dec 2026 14:45:13 +0800
Message-Id: <20261222064513.10427-1-yunye.zhao@linux.alibaba.com>
X-Mailer: git-send-email 2.19.1.6.gb485710b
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

Since commit 41425f96d7aa ("dm-raid456, md/raid456: fix a deadlock for
dm-raid456 while io concurrent with reshape"), interrupted reshape (e.g.
sync_action=frozen) makes make_stripe_request() return STRIPE_WAIT_RESHAPE
for native md too, so raid5_make_request() returns false and
md_handle_request() requeues via check_suspended. On a frozen,
non-suspended array is_suspended() is false and the clone was never
issued: bio_endio() completes the on-stack completion synchronously,
wait_for_completion() is a no-op, and the IO requeues in a tight loop with
no scheduling point. Each waiter pegs a CPU until a soft lockup fires;
each retry also floods the log via pr_err_ratelimited.

Gate native md on percpu_ref_is_dying(&mddev->active_io)
(= is_md_suspended()), as dm already is on MD_DM_SUSPENDING (commit
1d24d4c1ea1d ("dm-raid: only requeue bios when dm is suspending")). Only
then does md_handle_request() sleep on sb_wait after a false return;
otherwise keep STRIPE_SCHEDULE_AND_RETRY and sleep on
conf->wait_for_reshape, so waiters are scheduled out rather than spinning.
mddev_suspend() kills active_io before waking waiters, so retried IO
aborts, drops its reference and suspend still drains.

Tested on v7.4-rc7 (QEMU/KVM, mdadm v4.3, loop RAID5 grown 3->4 disks,
frozen reshape, direct IO near cursor): before, state R, 404 ticks/4s,
6.45M suppressed logs/5s; after, D in wait_woken(), 0 ticks, no soft
lockup over a 30s freeze, suspend completes, all IO succeeds on resume.

Fixes: 41425f96d7aa ("dm-raid456, md/raid456: fix a deadlock for dm-raid456 while io concurrent with reshape")
Signed-off-by: Yunye Zhao <yunye.zhao@linux.alibaba.com>
---
 drivers/md/raid5.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index d52adf81065a..1e26780482aa 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -6200,8 +6200,9 @@ static enum stripe_result make_stripe_request(struct mddev *mddev,
 	raid5_release_stripe(sh);
 out:
 	if (ret == STRIPE_SCHEDULE_AND_RETRY && reshape_interrupted(mddev)) {
-		if (!mddev_is_dm(mddev) ||
-		    test_bit(MD_DM_SUSPENDING, &mddev->flags)) {
+		if (mddev_is_dm(mddev) ?
+		    test_bit(MD_DM_SUSPENDING, &mddev->flags) :
+		    percpu_ref_is_dying(&mddev->active_io)) {
 			bi->bi_status = BLK_STS_RESOURCE;
 			ret = STRIPE_WAIT_RESHAPE;
 		}
-- 
2.19.1.6.gb485710b

