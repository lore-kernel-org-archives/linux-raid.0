Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308318;
	b=v4Adz+LDeOBKfgkbtvaYDzyl2deEMvgHORByxYN4DzBm2WCjMwpG5h90jb0mf1C0nhKL
	 N4JeM3dStnQQwBiyoyP4bviDtjUjiUJFakc9r48oJ4O9dNMn+hJrwazCH8X4x2OsJ9rzf
	 lOcSmtuLhIdxVOF7goNnOwteWCJL5hK6/WeAAI1qJz7zlSqzAMRIM2CDozizTTH5gizfj
	 w7wvkEMqVwMW9CEbffJ0xyQqWHqaNV68Xcg7w0mnwaWXx9eaSCPOFnlNuYhXIazfYbeRd
	 SPJcJL0iBklx0Z4tPMkI7fOchA4ed9V8Vgh7Rqb40e0PM14dc32L1J1YT6/mjWJmXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308318;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JRfce/mm9zeHaGbCjcWN9MV7RM2AiaisFh5XxYDrl6Y=;
	b=00cWAP7NJihQ7RnwlZTkJzf+tU+IsggxsY2UwoiHGKuJ2fykoyUephH137G4ux12YQKr
	 Q5GXQribdnHj0lWw6ZS0DXfRcArAQeVaPTba4Qi0Huo/9iKNgfizXvLVK2SAuxGhesmWt
	 UoyLU9GloA14a2VndJs9TgRRV3UzAJhAlIZIvPhC5z51XIL1PdRmLjyEixM+SNHGDwqXD
	 IrUJ7eFVnTISGCXe+i68fObDndY30wrpqRiwiqZm+WctuvzIXqa74C+shQA3MijXZbPl2
	 lsfbPoDWogIjqhiwbs662PJIS48r4yrmgXD1VwM74ixa6Gn/eakljFODuffVtdBJPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="skVQu/7i";
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418B3606A31A
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 18:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 418B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=skVQu/7i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798308315; x=1798567515;
	bh=JRfce/mm9zeHaGbCjcWN9MV7RM2AiaisFh5XxYDrl6Y=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=skVQu/7iv5HmLTst80UVWUp/IDfiSNh6FUvukm2ZCdXRP12n1NxCKkoZkbsJDLrrc
	 ZDzGshp9hKEE0uxB8rFLvV7SOEhMfzhIa56ZtvZCyQd5xIKhHyLgetHrSh58JRo7XQ
	 TAjsxeQBjh+2IvQokuzglxwljUinkBRNcVZOtwODB8tHze70janH1D3R61iGyjbHOz
	 rTcM4Wt7j+VVvE5/wLbWFK/uark+qf6SumVAjt9kSrrjPhqMCM928DmCjtMkTKIw/B
	 qC9jl6+1YXUzZaF3yHs22WFue4bOHm/Ou4etvucqFgFtj5I20sXKneD5p9F8kGOf5D
	 tcNvuXM9FWkHg==
X-Pm-Submission-Id: 4jxVr75VX5z2Sd45
From: Miroslav Cimerman <mc@raidlab.org>
To: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Goldwyn Rodrigues <rgoldwyn@suse.com>,
	NeilBrown <neil@brown.name>,
	Mykola Marzhan <mykola@meshstor.io>,
	Yoshinori Sato <yoshinori.sato@nifty.com>,
	Nigel Croxon <ncroxon@redhat.com>,
	linux-raid@vger.kernel.org
Subject: [PATCH v2 0/3] md/md-bitmap: don't trust a member's volatile write cache
Date: Sat, 26 Dec 2026 18:04:59 +0000
Message-ID: <20261226180502.1118456-1-mc@raidlab.org>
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

md clears the bit of a chunk 5 to 16 seconds after the last write to it,
even if the data is still in the volatile cache of a member. If this
member loses its cache, the members differ while the bitmap is clean.
Reads can then return old data without an error.

Patch 1 fixes a miscount that makes writes hang. Patch 2 would make it
easier to hit.
Patch 2 is for a member that loses power alone and is re-added.
Patch 3 is for a power cut of the whole machine.

The reproducers in patches 2 and 3 leave the members different without
the series, and identical with it. mdadm's own tests for RAID1, RAID5,
RAID10 and bitmaps give the same results with and without it. This was
tested in VMs.

Not covered:
- write-behind, see Nigel Croxon's "md/raid1: keep write-intent bitmap
  dirty until write-behind, copy completes".
- the lockless bitmap. From reading the code, llbitmap has the problem
  of patch 3 too: its daemon clears bits without flushing all members.

Changes since v1, all from Sashiko's review:
- Patch 2: remove the "fresh" flag. It could stay set too long, and then
  synced data was still lost.
- Patch 2: also cover an array that is started degraded, and a resize of
  the bitmap.
- Patch 3: fix a use after free.

v2 doesn't conflict with the patches from Mykola Marzhan and Yoshinori
Sato anymore. It also fixes their cases.

v1: https://lore.kernel.org/linux-raid/20261225134811.333219-1-mc@raidlab.org/

Found while analyzing findings of FuzzyRAID, my fault injection tester
for RAID.

I used an LLM to help with this series.

Miroslav Cimerman (3):
  md/md-bitmap: raise a counter of 1 in md_bitmap_set_memory_bits()
  md/md-bitmap: copy recently written chunks to a re-added member
  md/md-bitmap: flush all members before clearing bits

 drivers/md/md-bitmap.c | 125 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 116 insertions(+), 9 deletions(-)


base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0

