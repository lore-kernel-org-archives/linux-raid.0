Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975518;
	b=rtJ73QqiLqFoR6cEEYgxWHc8koMvhm+88jzlIy/f3MAF+tCWGmIkX+eRKKtJqrFsGSfb
	 KG3hLqqUkMbTAtbhmMjpbMwYdx/N8sJ1sP+bOAT2Jlu9+aoe+zXFOWcTCyB5MptoJNT/A
	 nstWA2MiIx8Gs/7rXGw/eNSjH0K/xzr3Ac6uhH3qWzk7TUP32ASfQTVOBrfzXWCylEnGy
	 xjUyoIpc2DU9Sov9+UY2GvOo7oizWkUDvFIVQfIWyMac9n41r7eqNjoTV0myJQtpF/6Lb
	 ChXmOjixB+G0oiv6prf3OZoidtBRN89gd0dI5ISkuQsBwWLSgwrQhDRoLSlfDN0YTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=I9G3pyCjKUBtb7DYaLriu2KX2kpA8XgnJgaAhyFUXSA=;
	b=qzVcaMp6N49d045fIXJJ4BNdCkzrHQ/8ltUzHJBJ1j5bcD05UqUfDTbgbx00UPr13io7
	 hWH2Yg8T9Q2wKIAiMOqHxfCMetqywV+eqZw2kpYXXFLcNI7572O6jE6oObQMJs+qliQXI
	 4RkR/j4EIlARhjVhnY4QenX9NFbxK8k6WKIZPqfqWIjCoYCeYIIZSyQnxU0m5v59hp8V4
	 J4Z7n3BxspyN/3GqOzkW9Nq0LbwOBKu56bdgNZdqJoCOZEJsCgeUWEDi6iA5ZE95sVqCM
	 nvATUbzpQ6vDxvprLEHYtYjZOjoNHv13Q9EPM/CkBy2JpFGvUebz/4Ix7NoJUbFO+xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2nw9lUU;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA148606A31A
	for <linux-raid@vger.kernel.org>; Fri, 11 Dec 2026 07:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA148606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k2nw9lUU
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4a7de733fa9so876744b6e.3
        for <linux-raid@vger.kernel.org>; Thu, 10 Dec 2026 23:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796975516; x=1797580316; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9G3pyCjKUBtb7DYaLriu2KX2kpA8XgnJgaAhyFUXSA=;
        b=k2nw9lUUrfTfsfCRA/Ur6PtyoAKHO5LIzF4UP/8GT6ROOuIVWDwIk1gdMkxQOsADTD
         WqNJtegjKFfAtGgXTlKS+VS+AnoaHXJHUo4o4RtChYl6qUgv1BUCEpgJQmmAErr5+PLW
         VeI420si8OfL6hDfxmPyFvO0hTIjWnYN3XcZC2Efq/CpWHB7RPC0eVaRkl6G6147dJd/
         NUirN8+PIC53ds/oH6N1w3M/jFDIRz34CooQqXe4ijAdDejXxKvkZFOgKVqTk6OTKMdQ
         WHphvOxho8YUWhpSuucFh9FWLC4+hr8zGW35I3RTMv+orxiGdHMuTrTI09jVoamc6Jre
         y8Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975516; x=1797580316;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I9G3pyCjKUBtb7DYaLriu2KX2kpA8XgnJgaAhyFUXSA=;
        b=cYx4Ig1+dn8UHIaD65ZCZ/U9CwVc4aCsaZzovILfusxJ57wFJaNM+S7mXoc+A3tHlg
         E9pglAuLVChH7NEApt+6SD3ngcxrDAEx0ywmZ3BH34zSxsuWldzW+0fjcYgNi0/OYs3g
         yZu6DJ8qLLGuyCF1zzWZaRR8YnNwal5XZ8Pw6PUraEsC7NKzqvvqGo7Nuw9ho9TFCbRt
         Jd4eB0lqw6co9jwCrpiFIgA6/lWp9wg98OBbY+z57C75rHauJP8TFyGIQ7937V2kV5mq
         CKnpaulmTHFVBuhsMMogQcaNk3rFX+gyA5JImeTAmpYFC/epo2Bi65RdPWU3h+09DqtG
         ArqA==
X-Forwarded-Encrypted: i=1; AL+hErG+nqWbVD1IggL0+xze09XetgshO39nfSHBc9am+uYW3UTo3VyU1UBIRFxivzvyIdq8OHBKzmtPM1Vn@vger.kernel.org
X-Gm-Message-State: APuU4Z8MCFb+xDHnUSeu2l1o8GfOzjt/5yJUiY14ybyHeBHXfdoriiuZ
	VF3VewY8PzCT2tUmVhPYpJbUfT6iqKnG2LnOTaa0j2wQn+Fy3LBGKvNJPqhErruC4fIH9MiExJP
	tVfpL5whQ5syPiwdj7PYJ8fJfvnGlLg==
X-Received: from iode20.prod.google.com ([2002:a5d:8e14:0:b0:9d3:b408:7991])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:4d6:90f3:74a2 with SMTP id 5614622812f47-57fc62fedcamr2149540b6e.45.1796975516396;
 Thu, 10 Dec 2026 23:51:56 -0800 (PST)
Date: Fri, 11 Dec 2026 07:51:55 +0000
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
Message-ID: <20261211075155.3695598-1-zhenwenliang@google.com>
Subject: md/raid1: can freeze_array() return while a normal read is still in flight?
From: Zhenwen Liang <zhenwenliang@google.com>
To: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, 
	linux-raid@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

freeze_array() sets conf->array_frozen = 1 under resync_lock and then
waits for get_unqueued_pending(conf) == extra. The first check of that
condition reads nr_pending[] right after the store, with no barrier in
between. On the other side, wait_read_barrier() does

	atomic_inc(&conf->nr_pending[idx]);
	if (!READ_ONCE(conf->array_frozen))
		return;

without the smp_mb__after_atomic() that _wait_barrier() has. On weakly
ordered CPUs (e.g. arm64) both loads can miss the other side's store:
freeze_array() sees no pending I/O and returns, while the read does not
see array_frozen and goes ahead. Callers such as raid1_reshape() then
assume the array is quiet while that read is still using the old
conf->mirrors (we found this last part by reading the code only).
smp_mb() after the array_frozen store, plus smp_mb__after_atomic() in
wait_read_barrier(), would close it. The write path (_wait_barrier())
already has its barrier, so it only needs the freeze_array() side.

The LKMM litmus test below shows the pattern (herd7 with
tools/memory-model: "Sometimes"; with both barriers: "Never"). Because of
resource limits I have not reproduced this on real hardware. If you agree
this is a real problem, I am happy to send a patch.

The problem was found with the help of a formal analysis tool we are
developing that uses AI assistance; I have reviewed the analysis.

C raid1-freeze-array

{}

P0(int *array_frozen, atomic_t *nr_pending, spinlock_t *resync_lock)
{
	int r0;

	spin_lock(resync_lock);
	WRITE_ONCE(*array_frozen, 1);
	r0 = atomic_read(nr_pending);
	spin_unlock(resync_lock);
}

P1(int *array_frozen, atomic_t *nr_pending)
{
	int r1;

	atomic_inc(nr_pending);
	r1 = READ_ONCE(*array_frozen);
}

exists (0:r0=0 /\ 1:r1=0)

Thanks,
Zhenwen
