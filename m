Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491551;
	b=YEYKqlp39HM28FQiK6QWZ07qp9yuXeUrSmfcCpsArCl1PllV+kVkcYqA+qLSbP/0XeAH
	 GVgfH9wg2tzqwd93R5N4gDydIT3/MJJWXqBsuwjGORdJhb3jlaEqyrxXF0Jiq64GPKSl0
	 UaepD39WJPvR//EJwNitoyoe/SaVUA0IDGo3llaiuHEJzC8zCrGxSMpY1E8pWtNfnZeVX
	 1Blw2YQW6gN3oWUqFGml23eP+YyKgu6FOMh04sITCGkIPtB4QsHodhJzqxbWpkFKiKsPm
	 Kq6mvVFZff7XQ5pyDqPtwp8N+Ix/BWPfkZ8xlc3chgrzj9rDFLB6fGfKW+sykI6HaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qozuN94yJ561gwgx1yzqKrnKbQ9d2Zip6EtUd7i0b0U=;
	b=Yu5Gy9aSvvmuICfNkX5YCCpqtl9p85AyAa0YprdIcOX2UFdd8FdNCIcnXDVp2GcetmKS
	 Hjh0DjiLfUtTdlBU5IpXAwhUYegheEDWzn0HmIa4tjoJPdnveXAJHGheYPU49dAhqjvsS
	 kphLxnumghppnKb2oqEp0LLfUabxHlzlAeaAa6fu4E2AidVOyvhdLy4Lfdly25aCXDuNX
	 9kmf9K2djoy9z5USBcWs85qh2zIIbeCP2FYRsnoC6adiv5zrrN/26+mq2tUZgAPRakL7a
	 y3fCLJlu9UjzF5Wyj26RrJwen3Vluuu63W2JbysDnXqg5gk5Ru2ry49+9iVheUZg22g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAPVGkoD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB2F606A31D
	for <linux-raid@vger.kernel.org>; Thu, 17 Dec 2026 07:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAPVGkoD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB3A1F00936;
	Thu, 17 Dec 2026 07:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491550;
	bh=qozuN94yJ561gwgx1yzqKrnKbQ9d2Zip6EtUd7i0b0U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAPVGkoDWjCeT423dN8q6+YGhWAFPCn6TCbbsu2dOGdxqP7h21W6iE3WVXMWyK2qX
	 br+hJvNfxNGCTWYkmMS7GcFYMwl/DvDrodoKOZSFy0p8xpV3jD9FGvN1Wv/RFTWNLo
	 Hm3OqswiEKTKtSZ90FuhHphFRDsKVOllldPXA1BgEK8U4o6kx6e13fOW7+AD6wBYM3
	 mkRSM+SpEmYT+W+cA05SRUWDT71Yylw1acePPa1wzWNQHvOjcutus4Rc8SWeIqXCzg
	 xQi0fAjOjX7+n4Wi1afRjAEwDwRlTS9iWaZA56TpjkecVA8hr/TglyqpUIgwzspEYq
	 oP7dydYT1pBcw==
Message-ID: <sashiko-outbox-274664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] block: fall back to IRQ queue when poll tag
 allocation would sleep
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fengnan Chang" <changfengnan@bytedance.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261217065839.3994629-2-changfengnan@bytedance.com>
References: <20261217065839.3994629-1-changfengnan@bytedance.com>
 <20261217065839.3994629-2-changfengnan@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:12:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] block: partial blk_mq_alloc_data init regresses commit
  9b79f86e0628
- [Low] block: missing Fixes trailer for commit 47f28b493daf
--

commit aa34489fcd9ac54f7e91fcdfd00420734247e3f4
Author: Fengnan Chang <changfengnan@bytedance.com>

> block: fall back to IRQ queue when poll tag allocation would sleep
>
> A bio submitted with REQ_POLLED but without REQ_NOWAIT can sleep in
> blk_mq_get_tag() when all tags on the HCTX_TYPE_POLL hardware queue are
> in use. For example, since commit 47f28b493daf ("iomap: don't make
> REQ_POLLED imply REQ_NOWAIT"), fs/iomap/direct-io.c sets REQ_POLLED
> without REQ_NOWAIT on general direct I/O writes because filesystem
> writes are not idempotent (only __iomap_dio_read_simple() sets
> REQ_NOWAIT). When the submitter is also the sole poller of those
> in-flight polled requests (such as io_uring IOPOLL over XFS/iomap or
> filesystems on dm-stripe), sleeping for a poll-queue tag self-deadlocks
> until the block layer request timeout fires.
>
> Reproducer (without MD):
>   # modprobe null_blk queue_mode=3D2 poll_queues=3D1 \
>       hw_queue_depth=3D64 memory_backed=3D1
>   # mkfs.xfs /dev/nullb0 && mount /dev/nullb0 /mnt
>   fio --ioengine=3Dio_uring --hipri=3D1 --direct=3D1 --filename=3D/mnt/fi=
le \
>       --rw=3Drandwrite --bs=3D16k --iodepth=3D128 --size=3D64M --number_i=
os=3D256
> Without this patch, fio stalls until the block-layer request timeout
> fires (30s).
>
> Avoid sleeping on a poll-queue tag inside blk_mq_get_new_requests()
> after rq_qos_throttle(): extract the request allocation setup into
> __blk_mq_get_new_requests(), try the poll-queue allocation with
> BLK_MQ_REQ_NOWAIT first, and if no poll tag is immediately available,
> clear REQ_POLLED and retry on an IRQ hardware queue with plug =3D NULL
> (so nr_tags stays 1 and we do not cache IRQ requests in plug->cached_rqs
> that subsequent REQ_POLLED bios in the same batch cannot reuse).
>
> An alternative is to flush the plug and poll HCTX_TYPE_POLL inside
> blk_mq_get_tag() instead of sleeping. That would keep overflow I/O
> polled and also cover BLK_MQ_F_TAG_HCTX_SHARED tagsets, but it would
> invoke driver ->poll() (including paths that take sleeping locks such as
> lock_sock() in nvme_tcp_poll()) and unrelated bio_endio() callbacks from
> arbitrary submit_bio() contexts while callers may hold filesystem locks,
> and would either spin or pay jiffy-scale timeout latency when hardware
> completions are not yet ready. Falling back to an IRQ queue avoids
> completion reentrancy in the submission path and dispatches without
> jiffy-scale stalls when IRQ tags are available.
>
> Known limitations:
> - On BLK_MQ_F_TAG_HCTX_SHARED tagsets (e.g. SCSI HBAs with host_tagset
>   and mq_poll), poll and IRQ queues share one tag bitmap. We keep
>   shared-tagset polling enabled here; if all shared tags are occupied by
>   requests that nobody else will poll, the IRQ fallback still waits on
>   the same bitmap.
> - When an I/O scheduler is attached, elevator limit_depth() may cap
>   shallow_depth and trigger IRQ fallback while tags are still free.
> - This addresses tag-allocation deadlocks only and does not alter
>   rq_qos_throttle() (wbt skips REQ_SYNC|REQ_IDLE O_DIRECT writes;
>   iolatency/iocost throttling still precedes tag allocation).
>
> Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>

[Severity: Low]
This fixes a poll-queue tag self-deadlock exposed by commit 47f28b493daf
("iomap: don't make REQ_POLLED imply REQ_NOWAIT").  Should this include:

  Fixes: 47f28b493daf ("iomap: don't make REQ_POLLED imply REQ_NOWAIT")

> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index 54ccfc43c27c2..2f293af966344 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -3036,24 +3036,17 @@ static bool blk_mq_attempt_bio_merge(struct reque=
st_queue *q,
>  	return false;
>  }
> =20
> -static struct request *blk_mq_get_new_requests(struct request_queue *q,
> -					       struct blk_plug *plug,
> -					       struct bio *bio)
> +static struct request *__blk_mq_get_new_requests(struct request_queue *q,
> +						 struct blk_plug *plug,
> +						 blk_opf_t opf,
> +						 blk_mq_req_flags_t flags)
>  {
>  	struct blk_mq_alloc_data data =3D {
>  		.q		=3D q,
> -		.flags		=3D 0,
> -		.shallow_depth	=3D 0,
> -		.cmd_flags	=3D bio->bi_opf,
> -		.rq_flags	=3D 0,
> +		.flags		=3D flags,
> +		.cmd_flags	=3D opf,
>  		.nr_tags	=3D 1,
> -		.cached_rqs	=3D NULL,
> -		.ctx		=3D NULL,
> -		.hctx		=3D NULL
>  	};

[Severity: Medium]
Does dropping the explicit initializers for .shallow_depth, .rq_flags,
.cached_rqs, .ctx, and .hctx regress commit 9b79f86e0628 ("block: ensure
that struct blk_mq_alloc_data is fully initialized")?

Commit 9b79f86e0628 added those explicit initializers because partial
initialization causes x86 compilers to emit rep stos, adding measurable
overhead on the blk_mq_submit_bio() hot path.  Restoring them keeps this
site consistent with the other stack initializations in block/blk-mq.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217065839.3994=
629-1-changfengnan@bytedance.com?part=3D1
