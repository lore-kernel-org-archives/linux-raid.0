Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205126;
	b=d8OKyb9McxpxGHc7WiIap3NvAJJ9/3BjfSSVDvFHedX2dJQt3LDlF+OHwtvpBfEuJkeR
	 32hH3XkGZKTqe01pVemH+FxMV79c4daYl5PZicDywKs39t+W585pwGBHBBYx+7wqUzRZx
	 4dWcCZNgsTrg5sKiTl/ZAAVtci2+WX4rvNBp7+Rcihtah69IA7pMZl9tbnMagBWVSNMQC
	 Qy+oox9nyK7blg5cC4664PmTIWcb08pkxh7h0tLRbHohXi8JHXK4JkEE6C1bKhiB5o53D
	 1ZdgjG4MAdEpCUtiutGbBi3ppttuk+5pTSiTrSJ4agXGYBbKobhQ8I5d5t1BPXxfyAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205126;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0U0JG4GxL6c3RVVsjkhvE52RbjdvVECHuQXox7U4/MA=;
	b=H7wf9zFE4rSE6sVDcTzkd46fwWzgAn8sbi34Z1+KBQ2hrrLUiGSnTdkc5kFVMZ86wlNH
	 6e6n1Bcq55WZ2/p5PldnYXekzWXq9bo4J3pHpgy/inh7DIkbwEpS7jbxGQ8yrLPVLK0UF
	 juGaq7Su91gFFcIuVhdIMl3qDCa6WN6vaDvCA5oeVYtezOaNe9VE4Qp5AA/IocEcmBlUh
	 jVJ/4CTvf0eeI+gfdnzCMstJ9Rkk9k8aoBBnCyVHHcbvXxP3s6Pao7NjryvjVNjnCqIJr
	 3l9CA0UDOtEMMIgEOl6hrxBbsqLPCFI+g8znbNEjRMt8Jq/eLyYBCX7POq/YczOToiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Gd2WeJrq;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5D3606A31D;
	Sun, 13 Dec 2026 23:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Gd2WeJrq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797205123; x=1797464323;
	bh=0U0JG4GxL6c3RVVsjkhvE52RbjdvVECHuQXox7U4/MA=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Gd2WeJrq3TsJHnijjbty+NsJIvlEW5hs1Tlr5/MI3r+vkWiSm/sdL1h6SlOYexV17
	 AF9vOadmqbmz91ap/rhp686hyPZV/QvC+x0w/SK7g3Dkmdl/AVvlsJTaRMwicAs+0D
	 wUgkGwKglGDyUkHbMbvnn6brnsHa/aXrHrLCwj8a0Xgak003QVvWiGRqFSQS/RsO4M
	 BUoVg4RDrCaVa1g0SWrFIMLMlVGiPzwG5+uqLPkt775DvebRPmAoWIH7803KcPyeWi
	 KhV/GEWk2LH/1H1LYk0cWe1tal9Dn0SeOtSHBthqKrv52nEhOusXdizB445M0LrBh7
	 SEzvCs6cPQWng==
X-Pm-Submission-Id: 4jnfrv6LQ7z2ScNl
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	NeilBrown <neil@brown.name>,
	Shaohua Li <shli@kernel.org>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] md: keep a recovering member's old data out of a resync
Date: Sun, 13 Dec 2026 23:38:32 +0000
Message-ID: <20261213233835.1407453-1-mc@raidlab.org>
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

2/3 is v2 of my raid10 patch from 5 December [1]. A resync no longer
takes a recovering member as the source of a row past its
recovery_offset.

That rule relies on recovery_offset. 1/3 stops md_update_sb() from
raising it during a resync. Test: RAID10 near=2 with 4 members,
assembled for a resync while one member was still recovering. That
member holds the first copy of its pair. A member of the other pair
failed at 38% of the resync. Blocks of 64 KiB that read back the
recovering member's old content after the resync, one run each:

  md-7.5      942
  1/3 only    942
  2/3 only    382
  1/3 + 2/3     0

A check reported mismatch_cnt 0 in all four, so a check does not find
these blocks. Neither patch alone gives 0, so stable kernels need both.

3/3 handles a row whose only valid copy fails to read during the resync.
It marks the row bad on the recovering member, so a read of the row no
longer returns the member's old content.

Changes in v2:
- 1/3: new.
- 2/3: don't overwrite a Faulty member by the new rule (Sashiko).
- 3/3 is new (Kuai's question on v1).

Prepared with help from an LLM.

[1] https://lore.kernel.org/linux-raid/20261205190740.1519480-1-mc@raidlab.org/

Miroslav Cimerman (3):
  md: don't take a resync position as a recovery offset
  md/raid10: don't take a recovering member as the resync source
  md/raid10: mark a row bad on a recovering member when no copy is valid

 drivers/md/md.c     |  4 +++-
 drivers/md/raid10.c | 47 ++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 47 insertions(+), 4 deletions(-)


base-commit: c526b7cd32f75fea6021ffdab287b81cf38ddeb7
-- 
2.53.0

