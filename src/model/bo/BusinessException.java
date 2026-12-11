package model.bo;

public final class BusinessException extends Exception {
    private static final long serialVersionUID = 1L;
    private final int status;

    public BusinessException(int status, String message) {
        super(message);
        this.status = status;
    }

    public int getStatus() {
        return status;
    }
}
