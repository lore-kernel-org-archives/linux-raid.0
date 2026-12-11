Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976187;
	b=tGMJZNrXjpfJMZikOW1M3/N0jAm/1vj9eI1qDHXLogmprsw6QXQOuxy1+L+VEhwTLxUB
	 3KK79BeLZ7kVhaJsRlBU1HC6UXDjISlFMoGFNSaXx2gHdUVGH7DHPiBcpHxIqMKcPKgN2
	 b55M1C5F4+VHPL6L3sL4nRb9zH1EZ4Ns0x3LPHlVXBl8jxRoW+Pt6flhw/QNm8I3PR3gi
	 RbQQLmtCjVPxMSJybMN2F+/vd6oOltDhhHWPxDdT8jrFkG6Z8rZueS6wbgu3mNS4Q6E+4
	 eVv5ETgnVpHJkg1uIw4iIy2ExUWgQLj9AQoVomcOIr4Ji6uUsO8MsMk/0bRGwQATsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976187;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:X-Lms-Return-Path:
	 Subject:Mime-Version:X-Mailer:Content-Type:In-Reply-To:References:Cc:
	 From:Message-Id:Content-Transfer-Encoding:To:Date;
	bh=+3bwcu7ARMMTOcWlCn0cJ3xUnDiwe3z9mmt1byb8ztQ=;
	b=ZVkUZz3L0pokpBzi3Pv195nEXwECeabbgcpuRbdEM5h36Juz6wn8vI3v65sy4UhSTaPo
	 PFc5oLW56Y/7y30sPZmNWfOekwgvTsGvq9xyapw12DSETseIkvhklu8bYk/GZnm/iYIlF
	 SjWatXL3tMGZSbsaaMbEZZZA2hUDt2zy1G01wXurKVaGIVJtbj32KKPaH/TKStqV4GRz2
	 BFP9daW+cPfuJmu+lQgXtWm7R8MjDyTbvP5HKm4O4dJXCvCAoJev5dmhCcLZPgUNATmR8
	 OSe7TRIjI+sjn5v1mgRbwRE0cFIBB4k9uvNG8VrVEK0Vrum+Zt0n6JYdu9y9xw6tRwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XKb8Q0tx;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B2C606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 08:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XKb8Q0tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796976182; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=+3bwcu7ARMMTOcWlCn0cJ3xUnDiwe3z9mmt1byb8ztQ=;
 b=XKb8Q0txLdh7vNgpid3CegKVePxk4KvHX84TE+FVEF/vX9UhHq4mXXlIY4fzfKXqEDb7WJ
 crlcNt5TM2FN7ZELxvU5PiGeCV9nDHPhUEvnAMXELTv0uDzaDWI9YCnA0yPh23x3Rmd/YY
 g8DfAyNnLElo7K06tXAvAcvh6Pold5pEJcFCUxJDNoBtIpJbb+57GZPe1OqadpzQl5nVS+
 U8+TXqTjDx5VZd8a1S6f/eC7xDrdVbN6ShN6LzxiZ1ItoAd1PG26WnIqSRLnjsU7iDXhaC
 Mzw9FHn2X2qFMNSSqvMf+ZZt0Vq2WGj0gHtWistdKWSGff9cobBVQieQQ0Lq1w==
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b1bae2c+073355+vger.kernel.org+changfengnan@bytedance.com>
Subject: Re: [PATCH 0/2] md/raid0: support I/O polling
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <4685396b-8c91-43fb-92a5-a0c5d8f90e95@fygo.io>
References: <20261201021717.135003-1-changfengnan@bytedance.com> <4685396b-8c91-43fb-92a5-a0c5d8f90e95@fygo.io>
Cc: "Song Liu" <song@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, 
	"Xiao Ni" <xiao@kernel.org>, <linux-raid@vger.kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>
Message-Id: <20261211080240.766109-1-changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
To: "Yu Kuai" <yukuai@fygo.io>
Date: Fri, 11 Dec 2026 08:02:40 +0000

Hi Kuai,

On Fri, Dec 11, 2026 at 01:55:03PM +0800, yu kuai wrote:
> On 2026/12/1 10:17, Fengnan Chang wrote:
> > Patch 1 implements ->poll_bio for MD and enables it for RAID0. A read
> > or write that fits within one chunk maps to a single member clone; the
>
> So this set require the whole bio just fit within one chunk, and I don't think
> make much sense. Do you consider how to enable polling in the more common case?

Thanks for the review. Limiting polling to single-chunk bios is indeed
too narrow. For v2, I plan to extend MD polling to a generic 1-to-N
polled clone group so RAID0 can poll both single- and cross-chunk I/Os
(and other personalities can reuse it later).

Before sending v2, I would like to confirm the core design with you:

1. Skip entry split and pre-allocate clones:
   For normal READ/WRITE REQ_POLLED bios (without REQ_PREFLUSH or
   REQ_ATOMIC), skip bio_split_to_limits() in md_submit_bio(). Once
   md_handle_request() holds active_io, if polling is unsupported (or a
   bitmap is enabled), clear REQ_POLLED and run bio_split_to_limits()
   there. In raid0_make_request(), pre-allocate and map all N member
   clones with GFP_NOWAIT under the same active_io reference without
   modifying orig_bio->bi_iter or resubmitting orig_bio through
   md_submit_bio() (avoiding mddev_suspend() deadlock and preserving IO
   accounting).

2. Clone list + bi_cookie state machine:
   Link the N md_io_clone instances via a union with the bitmap fields
   in struct md_io_clone (no struct size growth, and no REQ_DRV reuse so
   stacking with DM will not collide), anchored in orig_bio->bi_private.
   Keep a zero-extra-atomic fast path for single-chunk I/O. For
   multi-chunk I/O, serialize clone completion and md_poll_bio() with
   poll_remaining (including a submission reference) plus
   orig_bio->bi_cookie so either interrupt completion or md_poll_bio()
   can safely finish the group (never hanging active_io if a REQ_POLLED
   bio is never polled).

3. Fallback and deadlock-avoidance bounds:
   Cap polled clones per bio (e.g. 64); on limit exceeded or GFP_NOWAIT
   failure, free the unsubmitted clones with no partial submission and
   fall back to IRQ (or return BLK_STS_AGAIN for REQ_NOWAIT). In
   addition, require REQ_NOWAIT for multi-chunk (nr_clones > 1) polling
   so concurrent non-REQ_NOWAIT submissions cannot block in
   blk_mq_get_tag() waiting for poll-queue tags before returning to the
   poller; non-REQ_NOWAIT cross-chunk requests fall back to IRQ.

Two quick questions before I put v2 together:
- Does this MD 1-to-N polled clone design and RAID0 cross-chunk support
  look reasonable to you?
- Is it okay to land this framework and RAID0 support in v2 first, and
  extend it to other personalities (e.g. RAID1/RAID10) in follow-up
  patches?

Thanks,
Fengnan
