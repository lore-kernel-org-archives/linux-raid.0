Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598384;
	b=ERR2B4UtjrKR76eqxzmHn6azcvv7nxhwaUd1PXOJXJAupuD9etlgBg6cmU1NO7n2wJUw
	 jCpBpCjmnT+DAnNAqYo4MDCdCsdOVEmNwNy3T5DPhoRksKJNgBB1OeiwZLmEBf9W6tdup
	 NFxhUuSqlJ2cMYh4wto1tUnLx8nCk6l0aeO+DtRyMUkID5KCacMIa0VpvyeYwa/evmYJQ
	 pLlJ0X0PuPI7JCuoGI7AQ8XjRLD8LD5zSn6hMhWtidP/oQhFy9A3HsIWd14SW41JyFQ8o
	 5B6v586fevb/cORPXo5TOVdIY+EjovfHdIezZn+R1nxXAhXMkqUAeq6hpbOfYZ6zOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1wMwaO69UXIviK7jDRzTOkoWbvUR5avqSIFkw3wUohM=;
	b=vW+ejsIoqOIWf4SigKf6AxMBoMP65u5H++ZdmEehgF2oS8pREoiD1uZIT3PNY/5Z3Qix
	 csjPFSGOzmpobTneUlXFfi1IEpaG5BXqH9M5p3yXb6iDpiV0lCio+mtkCSNXchRk/w30f
	 O1p+MZzmL14J5QEW7jrJPrdADUbNBjw/yPnFSK2xFzKPPLdmW2cxU4ezASJhBr26ms+5e
	 OJTS6Sio3SqGm3Q6LVzIGJLhhomrv20O179VGu9Y8NK2FmdX8gaxW5zp9OlExye9TCmP6
	 b25ttMR+HnUC0NBke/KM3q/rhjGbFR3qu0sAq11O8tyTz2lByoCKbs64Knp37j69BrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVObBw38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EFF606A699;
	Fri, 18 Dec 2026 12:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVObBw38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93661F000E4;
	Fri, 18 Dec 2026 12:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598384;
	bh=1wMwaO69UXIviK7jDRzTOkoWbvUR5avqSIFkw3wUohM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VVObBw38WWdwanXTNwO5Ai1rQxYGns7jGM91U0W1U1Z25/ssGhNIyf8RjmM9IJdFn
	 hKuejDTIfJw3bCp5tQIAc7fiZGxSH6FzFFSrM/tmVkRnIKJPLUEPfVlJbKP9cwxIdd
	 WQ3+H/hslHLCS1rZQP0T65fhGe2lpM4xfY5t2tb3Kh+/AxgCVyw30OUVDYeALafO2S
	 SuLvdJxEU7NAVjbDIsNCSzKN4J3m7vS+48wCNKQl/wcMETxHSgeIN41niBfhhGTZyL
	 mR5t+L8MLXVQDucT5zXM9Rf+yGTd0IeTAatdxa8uHckhiV8O7u6AHyRAmQdidTKjYH
	 q9jPiNWzKnibQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	linux-raid@vger.kernel.org,
	joseph.qi@linux.alibaba.com,
	yunye.zhao@linux.alibaba.com
Subject: Re: [PATCH 6.18.y] md/raid5: clear bio status after waiting for reshape
Date: Fri, 18 Dec 2026 07:52:20 -0500
Message-ID: <2026-12-17-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216130454.61083-1-yunye.zhao@linux.alibaba.com>
References: <20261216130454.61083-1-yunye.zhao@linux.alibaba.com>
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

> This is a stable-only patch taking just that status clearing. It applies
> on top of commit 418b3e64e445 ("md/raid5: Fix UAF on IO across the
> reshape position") queued for 6.18.y/6.12.y, which replaces
> md_free_cloned_bio() with the completion wait.

Yu Kuai, Song: could one of you ack this stable-only form for 6.18.y and
6.12.y (this posting and its 6.12.y twin)? It is three lines from
661102bb87e4 ("md/raid5: split reshape bios before bitmap accounting"),
which can't be taken whole since it brings the llbitmap reshape bio-split
feature.

I'll queue it for 6.18 and 6.12 once an md maintainer has acked it.

-- 
Thanks,
Sasha
