Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975511;
	b=iaSQ85RGoi6FviysBdg/9tD+o55z7C95c4L7PwQ9I5iNLuMxdSURojADNN2gqDHlzHax
	 4/W7qxFPIA1HdYm2R+a3u5pzDn2OhukkfVk9tTbbetXTJCovA8yJZoXjFA2ngIWGgoPva
	 WA1EsJPF/La4EntYyrrKT0VwRMOLBq9pfmpaKSL5v/1ROycIO6tmR3CffgfZT/qG7Or+B
	 J6BtkLxbsjjZWMCX2jgxvXVt+fGEF3MHObt6o7pvDY26NH5pt9GCi927tCfm4h8HsZ8oT
	 vQFMV2nf52GIzjSX2tOQR2ydFHvhK/RIBMAY7cE3vsEtICVVR8KD71XrBsCQRq3NxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8bP/Pv6eB/HaJLuaxrF6EVSG09RlqFJc05ZNfETYfxE=;
	b=diTZK/NKTiW+rl73xa6SEhY1/ZIIaFOLTcihifKH7LsCmCyciA+Dw7rxEh0FBzagw4i9
	 BssFdgwuwwY3IXA0O7m937oEKL4BKMusGLX2UcHr3aoTufbTYh76iWAblg30KkSFWxl7L
	 00ERsizp1gFp46Z8IiIVMsqBaUnmKDtV6nJUtrNqAUnsIP7Uzq8al5WQB3wMMCcvRD5iX
	 OBK2yIpRz6LE5q1F0QC7VSNl2lOPyGhlO3JdiWQbkH3qA1yTyOlWi86EbrU1ZiBVhTYyj
	 zuV07Swst8fTdXYPjy1yxs6iL7V0xKUjrwVWeiCC5wJvKdl4zmQ85XkF3toclYdzHpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="J/aqTpn4";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D3F606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 07:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J/aqTpn4
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57eec0f63e8so797898b6e.2
        for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 23:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975510; x=1797580310; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8bP/Pv6eB/HaJLuaxrF6EVSG09RlqFJc05ZNfETYfxE=;
        b=J/aqTpn4KuYyNUmUQK6NI16ZCex/fq07UAYaNOP3UTuJjNWsOVJh5pUgcUfTVTUYWv
         5+oz07KJNhf2YL3ut0vtQak+7iS5vpUxBgXFyrJrXxGSygwyNK/xTWfHnmNBYTSwHvHv
         zF18SAn/kE7ChXz0cRsqM3X22/3SGrjaIL9O+fVvuu/cIKF6ZxDOa20QDN4WXYXvS6O4
         2VKxcZs/+y5FxI/HTXNARH7GHn7Y07FaKeQdNIwFTNSjx7PyvwuylYYKeRKshj1JuNGr
         AKkOmOsnQK9Y7XVoa2QgJyYZA98CTafFXBzBYGc330MKcIuVtcKeFDTpXM1fNNaoVGuA
         RgyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975510; x=1797580310;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bP/Pv6eB/HaJLuaxrF6EVSG09RlqFJc05ZNfETYfxE=;
        b=0dXmeV7OgH6SuEtIWbLcdq6TxC9niI3cVqPB21fhGdQMYxDODkA/G9QKWaRkgvvM0Y
         WvZbrRl9e7EOY+UZ59gvORhqm/w+l+tP6s9XbNVaYKP/oBShqwqbOg4gAQ0xy0oWgKX7
         IyQFvPscbqwtFYf01o1u34qp6tdLT/PmErHQRey2rkxMeazd5hbYecd+KpdiZU/S0o0B
         QdNAHLshB0nJazapb9by6CFaRQ2mDi/M0E9ZdiRAfF8VjzpsdbtxOUeJh/8C0nlbZ6nS
         d/DNM2IEYdJqczp37YzhelSWhezjwEXkEJ/cq190v3lAxmMEUL2L6FnFx2G1iuWLWnmf
         pFqw==
X-Forwarded-Encrypted: i=1; AL+hErHqNjQZgR9qYcQQLwsKvYrRGI/ibcdS5tEeJBt66K4776N1YbrNcrO20/lWmFa0PYswOnrTZCmlOI+q@vger.kernel.org
X-Gm-Message-State: APuU4Z8ExQt9hGUgxxFdyv8IQV7ssow80ubIzp5ZTfjrc1pWJbFpB2PJ
	1WTV0qQ+zyhbh3T6DCkdsWq3jyaFB04HQWkhR6dY9GKgly+Mel88ma2wPJBs1qn2Fjigyb4e/z+
	XqFJTp8+AgXvVnF12M7f1C5/HU9RdqA==
X-Received: from iogp20-n2.prod.google.com ([2002:a05:6602:c3d4:20b0:9cb:3bd8:aa36])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6505:b0:573:b059:4d5 with SMTP id 5614622812f47-57fc628778emr2073007b6e.11.1796975509732;
 Thu, 10 Dec 2026 23:51:49 -0800 (PST)
Date: Fri, 11 Dec 2026 07:51:47 +0000
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211075148.3695434-1-zhenwenliang@google.com>
Subject: md/raid5: possible lost wake-up between make_discard_request() and handle_stripe()?
From: Zhenwen Liang <zhenwenliang@google.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
	linux-raid@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

make_discard_request() does

	set_bit(R5_Overlap, &sh->dev[sh->pd_idx].flags);
	if (test_bit(STRIPE_SYNCING, &sh->state))
		wait_on_bit(..., R5_Overlap, TASK_UNINTERRUPTIBLE);

while handle_stripe() (and handle_failed_sync()) does

	clear_bit(STRIPE_SYNCING, &sh->state);
	if (test_and_clear_bit(R5_Overlap, &sh->dev[sh->pd_idx].flags))
		wake_up_bit(...);

The waker side is ordered by test_and_clear_bit(), but nothing orders the
set_bit() before the test_bit() on the discard side. On weakly ordered
CPUs (arm64, POWER; not x86, where set_bit() is a locked instruction) the
discard thread can see STRIPE_SYNCING still set while handle_stripe()
misses R5_Overlap, so the wake-up is lost and the discard thread sleeps
in D state until the next event on that stripe. An
smp_mb__after_atomic() after the set_bit() would close it.

The LKMM litmus test below shows the pattern (herd7 with
tools/memory-model: "Sometimes"; with smp_mb__after_atomic() after
atomic_or(): "Never"). Because of resource limits I have not reproduced
this on real hardware. If you agree this is a real problem, I am happy to
send a patch.

The problem was found with the help of a formal analysis tool we are
developing that uses AI assistance; I have reviewed the analysis.

C raid5-discard-overlap

(* set_bit/clear_bit = atomic_or/atomic_andnot, test_bit = READ_ONCE,
   test_and_clear_bit = atomic_fetch_andnot *)

{
	syncing=1;
}

P0(int *overlap, int *syncing)
{
	int r0;

	atomic_or(1, overlap);
	r0 = READ_ONCE(*syncing);
}

P1(int *overlap, int *syncing)
{
	int r1;

	atomic_andnot(1, syncing);
	r1 = atomic_fetch_andnot(1, overlap);
}

exists (0:r0=1 /\ 1:r1=0)

Thanks,
Zhenwen
