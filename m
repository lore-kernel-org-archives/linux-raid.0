Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168853;
	b=dUDiChyPs9YddBuyrgPJu3ZwvKL/kXZfraFJ7dfrN79j8Et6OhTXOTMNHNZDRR5LH98j
	 YrBo60o2E15788jEEClgz/VDVTSSnjZKOFk9crlHutbna/xrKs4LiWJGKjw5b9imNNK+V
	 Y9jYj2v/BvahvDEhLfDgvK/RrWGiXsTkvs7bZ4sAp2MSuyol5Jlc1zxilmAjQ/myGxB7Y
	 j+Y2jcIdmdjV3LiP338ZUdQzOaEC2Xtkn8UawfuMV6UHaFeTlccR5NKwOrfuHO5pkFV7R
	 erMMXZNPkZ10dWPnGJpAnqP2qvBIv6oM+3cPdLbj0OlMTweqp0dkGbXuwlxaUv+mx2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168853;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uvz9D2e6dogIzTjgFkasl01m0K4acCQBwzDJ4M/LB2k=;
	b=Lk6CWRwD3n1ldKQAHd5SHy+B+/k02NUT2Og+KBOEigEb91Rc/i7pwFd8L2LsmDwYiLL9
	 YzvlqC5yQPqaHdN6AxvVjR0iFOl6nHziao+84mhhT6oSgwxfPDCvl9OG/rkbHnVtYVLNC
	 0A2nCY/YoFlvswrorHqfEUCaOGHNrdAyiukIqdoJsJXvAEbTKHFy+SnrwOBGv4umWlbyY
	 t+BD/yb+TnNs7FzW5yRryRpsQOZELr5PiLmVU0/a3xjuMowZ+idWkW3xrSqdzE3oPPIN2
	 8QWYw4LcFymgw90nrsJq14oJgQ/6EuFOrFiXVllC8VOojV5cGAa8M5xjULqiRbrIATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=uCPRQ2pp;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA475606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 03:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA475606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=uCPRQ2pp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798168850; x=1798428050;
	bh=uvz9D2e6dogIzTjgFkasl01m0K4acCQBwzDJ4M/LB2k=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=uCPRQ2ppqfDozW9u7gMqNZS2qhK6ok4QFTOIuuiXTYpIvxmShmMXWQrHIrVn8hNVy
	 j6k8RYppW6YmkGPQfghxLZS/AnLRYkNOKpVHe29LWrq0qe7aHzorkT/IoVmh3aQ2hP
	 UcADRcoG0qWvu+56qgdRG3a3CMJKddJiSt07SOyI8izELyU+oXcwb2DszFnaAK2IL8
	 8Pya/BoMUckBAC4lqYIunqtMF4dLe+yeu45p73Fv8gnbUfzqTteLny4ZDvROnQ9ce7
	 x+t2ZRlkWnCOB9uFFsIGuw/QdbWeJfLTDX93lq6P4izuStiS5bHH6wDw22ZfSqK2S5
	 UCxwyP8EudRvA==
X-Pm-Submission-Id: 4jwWG64TNzz1DDWc
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Chen Cheng <chencheng@fnnas.com>,
	Doug V Johnson <me@dougvj.me>,
	Xiangpeng Wang <oos086914@gmail.com>,
	linux-raid@vger.kernel.org
Subject: [PATCH] md/raid5: don't drop reshape stripes with parity on a recovering disk
Date: Fri, 25 Dec 2026 03:20:30 +0000
Message-ID: <20261225032030.516119-1-mc@raidlab.org>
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

Growing a RAID5 while a replaced disk is still recovering loses data:

  mdadm -CR /dev/md0 -l5 -n3 --chunk=64 --size=64M /dev/vd[abc]
  # write data
  mdadm /dev/md0 --fail /dev/vda --remove /dev/vda
  mdadm /dev/md0 --add /dev/vdd
  mdadm --grow /dev/md0 --raid-devices=4

The reshape ends without an error, but about a quarter of the data is
wrong. RAID6 has the same problem with two missing disks and one new
disk.

The new geometry has an empty slot. If the parity of a new stripe
belongs on the recovering disk, analyse_stripe() counts this disk as
failed too, because the parity is not computed yet. This is more than
max_degraded, and handle_failed_reshape() drops the stripe without
writing it.

The parity is only computed and written, never read. Count it as in
sync, same as the data.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: 788e4139463f ("md/raid5: fix reshape deadlock while failed devices more than max degraded")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
With bad blocks on too many disks, the reshape still ends, and it still
drops the affected stripes without an error. Doug V Johnson and
Xiangpeng Wang reported this. It needs a separate patch:
https://lore.kernel.org/linux-raid/010101a142f570d2-8a719acb-e1b2-4d74-82f8-b2138eab84da-000000@us-west-2.amazonses.com/
https://lore.kernel.org/linux-raid/CAN-7FDFhrv=Pg9FfwJ8C8jEqfQaAqeJyJryjoN+_6+M+AzkpcA@mail.gmail.com/

I prepared this patch with help from an LLM.

 drivers/md/raid5.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
index 29d4f57e4b54..502e53159245 100644
--- a/drivers/md/raid5.c
+++ b/drivers/md/raid5.c
@@ -4845,6 +4845,11 @@ static void analyse_stripe(struct stripe_head *sh, struct stripe_head_state *s)
 			 * it official.
 			 */
 			set_bit(R5_Insync, &dev->flags);
+		else if (s->expanded && (i == sh->pd_idx || i == sh->qd_idx))
+			/* The parity of a new stripe is not computed yet,
+			 * but it is only written, never read.
+			 */
+			set_bit(R5_Insync, &dev->flags);
 
 		if (test_bit(R5_WriteError, &dev->flags)) {
 			/* This flag does not apply to '.replacement'

base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0

