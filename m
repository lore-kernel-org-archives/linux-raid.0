Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206502;
	b=eEmMXDISMrR2HA2e+DWjv8CcP10F1CelKZUQyBQCE+MPbynMqGSJfFfcAjiJTj3qZL0L
	 qqoq9t+5/7EQc77Wr95Hmzf8iQ+k4LJCyi2CzSUXCzE9SMrj8pFKR7TysLszjzL6H77in
	 vfiQ+vhZAn/vNskuUAEiMoUs4PEGMgXAjJ6f0QGcqb0VlKmih5htR6AbaZFI7UjM3L2aV
	 2t7mrfVZzDii4eLaZcVz770oTCRIrukW2sUM8aFl8gIz7W0O2buGg+/P9kG6KgFfTgJaR
	 CRDaWOV5M0MCGdo2wkcR+lxGoskQwrg4XAZHjluN27hSLjWbe8/Ih0z9VTNiab1ZlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206502;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dNCpeOY4SPmugIMWk4xs7pVMIzWZZJFoxnUdepq0CC8=;
	b=l+EyUDgw9Czc6lfto4gdqbNrVOtcmSFhwLFBEXN8CoGrYlbRU+HxUP/qv71MOODUWaN7
	 hWS3Ralpn7tICIiQC4fWVyg8MzfY4+LH42GJbwJfCOVqEBibL7Z7aVwaNav07Vw/GduZ8
	 7iml4dznIC5X097fWghNj8tmfCAVcgzkxxI1gs3iJzWLz+4GzaLCYBAQqFtu7SEOgPYwY
	 O59xUZrZrB1xyP/9Lru9P0pItAbos9iEWmVxlAY4318r8TxsuFAOMDfxVNo9IF2D7lNYX
	 8X/KuOWIGxLgJhYMUt43CC+3mlolmDwfPALkm1EI/ZAnmS+MfOQqETn4U1dn+iFsaiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=bfj5OpFx;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD1C606A31A
	for <linux-raid@vger.kernel.org>; Fri, 25 Dec 2026 13:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=bfj5OpFx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798206499; x=1798465699;
	bh=dNCpeOY4SPmugIMWk4xs7pVMIzWZZJFoxnUdepq0CC8=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=bfj5OpFxMyhfylP9MjMy9ugKZK0r1K7p46h0+UZs68U5jqy2jWlvwJVsG/m6UOi1k
	 dEbe319qEr5DjFcPChuk36tbOgG2pCY8OtRbGvwvhzFwR00+OXiQQIHIRqN2h88axr
	 a3A1fPxkH/f3dkP2Ar46vYnTPA0Y7AdKvpZX/Q+LMzo/MWyVULrjcJOP7ANZfLI2al
	 L1ZPgbk8BDTOleakIABYtunN8R+u5Cje18APsnqRXrnd9QH8+FimB8hsA3V//xGQZX
	 aTwIYtdSAplfEzH60VqprlzQoCmdGeRyZy6JkIYhgH1EcM6XUt5tE0de2GnHUeourF
	 4op5sk8wIRZhA==
X-Pm-Submission-Id: 4jwnB911vyz1DFHS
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
Subject: [PATCH 0/3] md/md-bitmap: don't trust a member's volatile write cache
Date: Fri, 25 Dec 2026 13:48:08 +0000
Message-ID: <20261225134811.333219-1-mc@raidlab.org>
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
- an array that is started degraded, see Mykola Marzhan's
  "md/md-bitmap: keep dirty bits when starting a degraded array".
- write-behind, see Nigel Croxon's "md/raid1: keep write-intent bitmap
  dirty until write-behind, copy completes".
- a size change. It clears the bits of all chunks that aren't marked
  NEEDED, also of the recently written ones.
- the lockless bitmap. From reading the code, llbitmap has the problem
  of patch 3 too: its daemon clears bits without flushing all members.

Mykola's patch and Yoshinori Sato's "md/bitmap: keep dirty bits of a
degraded non-persistent array" change the same test in bitmap_load() as
patch 2. To resolve the conflict, take their test and keep the body from
patch 2.

Found while analyzing findings of FuzzyRAID, my fault injection tester
for RAID.

I used an LLM to help with this series.

Miroslav Cimerman (3):
  md/md-bitmap: raise a counter of 1 in md_bitmap_set_memory_bits()
  md/md-bitmap: copy recently written chunks to a re-added member
  md/md-bitmap: flush all members before clearing bits

 drivers/md/md-bitmap.c | 127 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 121 insertions(+), 6 deletions(-)


base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4
-- 
2.53.0

