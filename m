Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205129;
	b=BtIg9PlrGQNOQ5SYxnsuwa7KBBQCQri5SsK8uovOXN74xl3P0XsmihkAhE2DVIIE/Mtx
	 FVMy4OKL8pMbdvuaTxS8jJlSEmzecQFwl61SzY2rOT09y/O6gPj9JAH4Gg46tcj+uE0HH
	 X7YZjG47yLOnKTrOqk65e+oVWHPsrRfbggmIdBYckjGM0iUtq08W05gCHYjVPotBa1Dp1
	 t4fEUsxB+NOsq0IqvG51wGSUV3ytiAslRI0m1tvTcXI1B3iY+4ZLTf619PLWPGNclgtwE
	 U0SRK3WZb4zYelvvkw1KsvYeBMPJJSMK2SdXRyXtZQhg5GRt9GRbMDbNSzHqmQ/mGUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205129;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sdsr9LBZFgUan3XNwQplQLM/5AdjiKuFJRWDJxWxYkU=;
	b=l5Rmyp95gGK52lqaDzeRwEhgmj3f9f+G3lh8QsN6UotWqFlK0pi5nmN9tKJDXZZJud0q
	 2wwBkXwHEm85ue6385IsPiv1yK9rdG0DzKVp+qs2pndkrqfEv/N7o3oYKHLrOjEj6+UsO
	 sdNeoRgaepxF6lgy4WkEHDGfHrgByTRqUpi0G0jwwmhDcLBqqP+D2xQAf4sEMNvSgegDg
	 KnyDTBiDIZfuuobVIE4f00SqBpYtBcOlKSuYJQFTgTy/tEhuF4Cu36AnP+sfDA1Ny9vkY
	 e3xqMRf4HFCc4FwCIaH0fhQ5Qc56HhHnpb2oWW8/GzhdwC1dzXa/9kjA8W76kNBI2NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=UQkI2sZq;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40ED606A330;
	Sun, 13 Dec 2026 23:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40ED606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=UQkI2sZq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797205126; x=1797464326;
	bh=sdsr9LBZFgUan3XNwQplQLM/5AdjiKuFJRWDJxWxYkU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=UQkI2sZq1GjF1fWl+oZO3/DDMVJeYalGwfqhImu9VFLLtrZysK5SgmxPQEVs6o8HT
	 GlvHszp/4Jq4py6A8zV4NxsNKzwvtnMpXZvg4oKsgYJuNTw8RiKrrMK0GEbfFSBD2Q
	 Vw9Gbne9NrnaMY4MAzpYkU6fax88y7aBs+iLXhmZSt86VFudrWyWgZslJAY5EnO8n1
	 h/f9rldYPi9k6qe5lC4vuIoytpVq/QEdzswD/3lap3ewaBbBy7BPYz34Y5QBE58KuP
	 a2xOxu/MoX2qA7Eh1Qeh+SqeOC9fqvBicSXqfPVZGKrzAvq5g94Z7HD5FGWr+4xVwR
	 4YgHRjX0eKp4Q==
X-Pm-Submission-Id: 4jnfry2QvTz2ScNx
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	Shaohua Li <shli@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] md: don't take a resync position as a recovery offset
Date: Sun, 13 Dec 2026 23:38:33 +0000
Message-ID: <20261213233835.1407453-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233835.1407453-1-mc@raidlab.org>
References: <20261213233835.1407453-1-mc@raidlab.org>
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

md_update_sb() raises the recovery_offset of each member that is not
In_sync to curr_resync_completed when a sync runs with
MD_RECOVERY_RECOVER set. The test of that bit is meant to limit this to
a recovery. But md_error() and add_bound_rdev() set the bit on a
degraded array, also during a resync.

A raid10 resync counts array sectors. With near=2 over 4 members, a
recovering member then gets about twice the device offset the resync
has reached. Until the resync reaches the raised offset, read_balance()
can read the rows in between from the member. These reads return the
member's old content without an error. The next patch makes the resync
trust recovery_offset when it picks a source.

Don't raise recovery_offset while MD_RECOVERY_SYNC is set.

Found while analyzing a FuzzyRAID finding.

Fixes: db0505d32066 ("md: be cautious about using ->curr_resync_completed for ->recovery_offset")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
v2: new patch.

6.12+ like 2/3: before 4b10a3bc67c1 ("md: ensure resync is prioritized
over recovery"), no resync ran with a recovering member.

Tested with the setup in the cover, the resync frozen at device sector
65280. md-7.5 raised recovery_offset from 8448 to 97792, and 698
blocks of 64 KiB read old content: 444 rows the resync had already
overwritten from the recovering member (the bug 2/3 fixes) and 254
rows between 65280 and 97792. With this patch the offset stayed 8448,
and only the 444 read old content. raid1 and raid6 read all data with
and without this patch. With it, the raid6 recovery starts at 8192
instead of 48432.

 drivers/md/md.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index c71c3b043496..8234869ca68e 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -2853,13 +2853,15 @@ void md_update_sb(struct mddev *mddev, int force_change)
 	 * First make sure individual recovery_offsets are correct
 	 * curr_resync_completed can only be used during recovery.
 	 * During reshape/resync it might use array-addresses rather
-	 * that device addresses.
+	 * than device addresses. MD_RECOVERY_RECOVER can be set
+	 * during a resync too, see md_error().
 	 */
 	rdev_for_each(rdev, mddev) {
 		if (rdev->raid_disk >= 0 &&
 		    mddev->delta_disks >= 0 &&
 		    test_bit(MD_RECOVERY_RUNNING, &mddev->recovery) &&
 		    test_bit(MD_RECOVERY_RECOVER, &mddev->recovery) &&
+		    !test_bit(MD_RECOVERY_SYNC, &mddev->recovery) &&
 		    !test_bit(MD_RECOVERY_RESHAPE, &mddev->recovery) &&
 		    !test_bit(Journal, &rdev->flags) &&
 		    !test_bit(In_sync, &rdev->flags) &&
-- 
2.53.0

