Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326002;
	b=MrXFh1eP7KDERwggh4tovERL1v/Vz4Tbk9X8gku4UOdRm5ZcoHp9bSIEd5qCVpf1ABeP
	 Ay9tUAUjAly/moUPx4hMhPoRyzo8hniMepMtpIVh/kfAy+Kx4nwdLE2PkHRA8f0jHiXDL
	 DF8DcSjDmyZOtysfQSIAapKhev6eW1G/GWjvH9FkbR/SrGlQDW7AlxytgmjQQRLlpF1v7
	 4i0EztGX1f/s3f4Ti3QErQmbUwEHXEjupCe103hkQUPnLpY6WUKLfywuj45mykJLCiwuu
	 HdQhTNvgejHxqU0uJBcuftjACkbI5a1+X/iHfnxmbFJY2iDVp6FWH5IWDUoE4IZTryQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326002;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:X-Original-From:X-Mailer:
	 Subject:Mime-Version:Cc:Date:X-Lms-Return-Path:To:
	 Content-Transfer-Encoding:Content-Type;
	bh=7tAhFrdOkI+6pQBRM5R+e/ZrKK726/7qGr6OhHoFZ5Q=;
	b=ZH9BuZXTspg9odbwlS910eCVPJMsXea/strpRpZYjfXTKDoDMLplXgaixNqKtUJ7ZuUK
	 4y+o2lnayMX+SYa1ONK7WoqJvbU435O4l89sWsS2+plEXQAqrbNTquXJJoizEkba9B368
	 p0SucTxxrtC1CDhmdVsarWVsQ8H819QEITObNo2dI1vCMMlw4b6vg4aE2XD0dRfnFDRSB
	 rlONjuJUUUl5qcthn3xWPu9DkDKK+BxHvMRTF9hC015eEsMRTW2ke0D43MTZDWlGcrNes
	 wfPnh15XtONek9YCJlPuXgmOPBk8fFzYLwyVvhaTZTjVcBYcRPydNRiHOYKxn5N3Mzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jTbA8juG;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2777606A334
	for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 09:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2777606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jTbA8juG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797325997; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=7tAhFrdOkI+6pQBRM5R+e/ZrKK726/7qGr6OhHoFZ5Q=;
 b=jTbA8juGvFudPSxLmQizmSAWJZIjPmu9fqbXi+OSbPskwkDEt/XLqWI0zlkRpmTLZTmeBV
 cb1GRaWrc2ay8yo2fgkTlxxOYv+EoPP/wOxELIkd5n0nejFyU5D502LDcraKIryoHedAdd
 +B4J0z40aVYrJ4Yv349nktwtqUjrdxCE3kALUkvl5ybehIWKAWo/jg/ycWtgU+vKF32DKU
 89K2xfAzlbQk3yYMlntqJgOE87sLxJol6Kx1aYy2yJDhtgDP4lH3VrUpIwIbsSnJjxlRyc
 JBY5C0slvFXEepqDIyksGryU0UHTd+we26JLPZw0lRJLOXY/K8/2Jfsfgv9cSQ==
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Message-Id: <20261215091259.17445-1-jiacheng.98@bytedance.com>
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Subject: [PATCH] md/raid5: reject zero chunk size when resuming reshape
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, "Song Liu" <song@kernel.org>, 
	"Yu Kuai" <yukuai@fygo.io>, "Li Nan" <magiclinan@didiglobal.com>, 
	"Xiao Ni" <xiao@kernel.org>, <stable@vger.kernel.org>
Date: Tue, 15 Dec 2026 17:12:59 +0800
X-Lms-Return-Path: <lba+26b2104ab+015714+vger.kernel.org+jiacheng.98@bytedance.com>
To: <linux-raid@vger.kernel.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

raid5_run() resumes an interrupted reshape before setup_conf() is
called, so the chunk size has not been validated yet. The resume path
calculates here_new and divides it by
max(chunk_sectors, new_chunk_sectors) * new_data_disks. Both chunk
fields can be zero when SET_ARRAY_INFO supplies a chunk size below 512
bytes, or when chunk_size and reshape_position are written through
sysfs while the personality is not attached. max() then returns zero
and sector_div() is passed a zero divisor.

Reject a zero chunk size in the resume path before the division. The
check in setup_conf() runs too late, and commit a41bb2ee1aca4
("md/raid5: reject zero-sector reshape chunks") only covers
check_reshape() and raid5_start_reshape(), not this array-start resume
path.

Fixes: f67055780caa ("[PATCH] md: Checkpoint and allow restart of raid5 reshape")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
 drivers/md/raid5.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index b91545ce090de..64ed926540d86 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -8070,6 +8070,11 @@ static int raid5_run(struct mddev *mddev)
 		 */
 		here_new = mddev->reshape_position;
 		chunk_sectors = max(mddev->chunk_sectors, mddev->new_chunk_sectors);
+		if (!chunk_sectors) {
+			pr_warn("md/raid:%s: invalid chunk size 0, cannot resume reshape\n",
+				mdname(mddev));
+			return -EINVAL;
+		}
 		new_data_disks = mddev->raid_disks - max_degraded;
 		if (sector_div(here_new, chunk_sectors * new_data_disks)) {
 			pr_warn("md/raid:%s: reshape_position not on a stripe boundary\n",

-- 
2.39.5
