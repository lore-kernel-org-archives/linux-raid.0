Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161942;
	b=Ggb5KvpckbvKzdpV/KulDqjjmfrlxwnAPtStRfaXJbgM1xlSgMOgwmSNPaiUmxJsNrJL
	 dW243v8XZEUcO2Ryt4mIfKfMn6PcSA3yo9r1uQgixwbY3reh7lm5Q4DE/PMJ5S0diNhp7
	 jZP8N0xiRXKL1oyF2pa63FKk4eeRq6tpY0uqfKyqXCHYI/BCs9xch4piA+pUvuQTgwAno
	 mC+lqG2xDMhfGsadkYplWYfLnVtqgry1VJg6M8EIizAl9/hRLeeb3WG3U+wgBr2Gn+Mq3
	 XkZPsyk5FkXwHGuLIzyZNxopArSEUmsDCQteDZTT87cpGiblg7NkEgme6Y6P5MLMXRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161942;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Wu/dvzCV6hp/Fy5oN+EfDEbVKVu9eZWIdnARP9Y6GMM=;
	b=ZXDuZB2QKofT/Pt6c6nYKs9xD1weJpWomOnrqtR73KTkL5wfLwmIHaj3CAfKXBh+Kl34
	 dFh1h9gBLXZ7aPSt4kQNnekg3wlbz+nW2Z8oo92LGKH9g2YBynJNoX3vbHN1FdR8Wzyep
	 OqSz43nLWEHYuyCOal95gAXZSgwkY1X8/vthuWR8yNSgSDUMDkbNHzssL8vJBirmbs3OB
	 N8RbYTllEjwhEIgK8jEeDezDlPCYALoiiqdeXcirInthBW8c9TvpA0JKVkBv2Du5XcO29
	 q+v8wAUU3ILpwJw2aWJSbyn8PfN17xKuC0ArV5CkvGU5vmF/3Wc0/G2xsvq4dEPXWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Eo6ILUMI;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3566B606A31A;
	Fri, 25 Dec 2026 01:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3566B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Eo6ILUMI
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 3778AC9358; Fri, 25 Dec 2026 10:25:40 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798161940;
	bh=9RrKBg5teppFk4vkB7QZn6YY/xYYewApu4JtgRPCsW0=;
	h=From:To:Cc:Subject:Date:From;
	b=Eo6ILUMI6LdgKI24DnFUdDXMKBLAFcqfvrvOcIXtqphUgmA7vfIwXE2ZIawP3Wx2S
	 DN6mKwTA6G5Iu/6/SwAKo7EAVrFgKckCs83lU130YgUgw/rQE8y8OvB+eiSDYRAc12
	 wZRJmfSHPdyjfcm2gRk5scbd/9ul62nQBHIT/zXHda53TK++Oy4bRLhH0LYiAgH5Tv
	 7bc1nGYHcG/2A8bb68iTDbVAQmV69AGyNtNrxsDcm/teQsq8QXpepOxQ2L1uN9ltXa
	 TfQ7DMGOoNZ3hun9MlhmuFdTUzJI0iYJddIq7QfsBW9yOMwvD4ZPys60GQi616m7Tl
	 16yF1/v0Fr4GQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Ni Xiao <nixiao@fygo.io>,
	Amy Chiang <amychiang@qnap.com>,
	linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 0/3] md/raid5: fix data loss when a reshape is interrupted
Message-ID: <20261225-md-raid5-reshape-0@snowrabbit.org>
Date: Fri, 25 Dec 2026 10:24:07 +0900
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

A RAID5 or RAID6 reshape that moves the data offset needs no backup file,
because the kernel updates the superblocks before it overwrites anything
that they still describe as the old layout.  There are three cases where
it does not do that.  If the machine then stops, the array assembles and
finishes the reshape without an error, but part of the data is wrong.

The first patch is for a reshape that was started since the array was
assembled.  Amy Chiang described this in 2018 and suggested the same
change.  The second is for the case where the write ends exactly where
the remaining reads begin.  The third is for a data offset that changes
by less than two chunks.  With the smallest change that mdadm allows, all
three are needed.

I tested this by killing a guest at random times during a reshape and
comparing the array after the next assembly: adding a disk, going from
RAID5 to RAID6, a larger and a smaller chunk and another layout, forwards
and backwards.  Without the patches, changing the chunk size or the
layout left wrong data nearly every time the reshape was still running.
With them it did not happen again, on the md tree and on 6.1, 6.12 and
6.18.

One small window is left at the very end, with or without the patches.
end_reshape() sets the new data offset and marks the reshape as finished,
but the chunk size only follows in raid5_finish_reshape().  If the
superblocks are written in between and the machine stops there, they have
the new offset with the old chunk size.  I hit this in 9 of 1200 runs
that were aimed at the end of the reshape with the patches, and in 16 of
1200 without.  It is a separate problem, so I left it out of this series.

There is a cost when the offset changes by little, as the superblocks
then have to be written for each chunk.  With disks that take 5 ms for a
request, going from 64K to 128K chunks on 3 x 256M took 32 seconds
instead of 7.5 with the smallest offset.  With the offset that mdadm
picks when there is room, the time did not change.

The three belong together.  By calculation, there are a few unusual
geometries that are safe today and are not with only the first patch.

The series is against md-7.5.  6.1 needs a small change in context.

Showta Ishizaki (3):
  md/raid5: set min_offset_diff when a reshape is started
  md/raid5: update the superblock when readpos meets writepos
  md/raid5: calculate readpos and safepos of a reshape exactly

 drivers/md/raid5.c | 92 +++++++++++++++++++++++++++++++++---------------------
 1 file changed, 56 insertions(+), 36 deletions(-)
